// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/base.dart';
import 'package:news/models/article_model.dart';
import 'package:news/models/category_model.dart';
import 'package:news/models/source_model.dart';
import 'package:news/pages/home_view_model.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsPage extends StatefulWidget {
  CategoryModel category;

  NewsPage({super.key, required this.category});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends BaseView<NewsPage, NewsPageViewModel>
    with SingleTickerProviderStateMixin
    implements NewsPageConnector {
  Source? source;
  TabController? tabController;

  @override
  initState() {
    super.initState();
    loadSource();
  }

  @override
  loadSource() async {
    if (source == null) {
      SourceResponse sourceResponse = await viewModel.getSources(
        widget.category.category,
      );
      source = sourceResponse.sources[0];
      tabController = TabController(
        length: sourceResponse.sources.length,
        vsync: this,
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => viewModel,
      child: Column(
        children: [
          FutureBuilder<SourceResponse>(
            future: viewModel.getSources(widget.category.category),
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (asyncSnapshot.hasError) {
                return Center(child: Text("Something went wrong"));
              }

              SourceResponse? response = asyncSnapshot.data;

              if (response == null) {
                return Center(child: Text("No sources available"));
              }

              return DefaultTabController(
                length: response.sources.length,
                child: TabBar(
                  controller: tabController,
                  onTap: (value) {
                    source = response.sources[value];
                    setState(() {});
                  },
                  unselectedLabelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff171717),
                  ),
                  labelStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff171717),
                  ),
                  indicatorColor: Color(0xff171717),
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  tabs: response.sources
                      .map((source) => Tab(text: source.name))
                      .toList(),
                ),
              );
            },
          ),
          if (source != null)
            Expanded(
              child: FutureBuilder<ArticleResponse>(
                future: viewModel.getNews(source!.id!),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(
                      child: Text("Something went wrong ${snapshot.error}"),
                    );
                  }

                  ArticleResponse? response = snapshot.data;

                  if (response == null) {
                    return Center(child: Text("No articles available"));
                  }

                  return ListView.builder(
                    itemCount: response.articles.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            backgroundColor: Colors.transparent,
                            isDismissible: true,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            context: context,
                            builder: (context) {
                              return Container(
                                height: 413.h,
                                margin: EdgeInsets.all(16),
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Color(0xff171717),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  spacing: 8,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        response.articles[index].urlToImage,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      child: Text(
                                        response.articles[index].content,
                                        maxLines: 5,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        viewModel.openUrl(response.articles[index].url);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16.r,
                                          ),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 16.h,
                                        ),
                                        child: Text(
                                          "View Full Article",
                                          style: TextStyle(
                                            color: Color(0xff171717),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            height: 1.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Color(0xff171717)),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  response.articles[index].urlToImage,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                child: Text(
                                  response.articles[index].title,
                                  style: TextStyle(
                                    color: Color(0xff171717),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Spacer(),
                                  Text(
                                    timeago.format(
                                      response.articles[index].publishedAt,
                                    ),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: Color(0xffA0A0A0),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  @override
  NewsPageViewModel initViewModel() {
    return NewsPageViewModel();
  }
}
