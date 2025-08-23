// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/base.dart';
import 'package:news/models/category_model.dart';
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
  TabController? tabController;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<NewsPageViewModel>(
        create: (_) => vm..getSources(widget.category.category),
        child: Consumer<NewsPageViewModel>(builder: (context, value, child) {
          if (vm.isSourcesLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (vm.sourceResponse == null) {
            return Center(child: Text("No sources available"));
          }

          return Column(children: [
            DefaultTabController(
              length: vm.sourceResponse!.sources!.length,
              child: TabBar(
                controller: tabController,
                onTap: (value) {
                  vm.setSource(vm.sourceResponse!.sources![value].id!);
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
                tabs: vm.sourceResponse!.sources!
                    .map((source) => Tab(text: source.name))
                    .toList(),
              ),
            ),
            if (vm.isNewsLoading)
              Center(child: CircularProgressIndicator())
            else if (vm.articleResponse == null)
              Center(child: Text("No news articles available for this source"))
            else
              Expanded(
                  child: ListView.builder(
                      itemCount: vm.articleResponse!.articles!.length,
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
                                          vm.articleResponse!.articles![index]
                                              .urlToImage,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 10,
                                        ),
                                        child: Text(
                                          vm.articleResponse!.articles![index]
                                              .content,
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
                                          vm.openUrl(vm.articleResponse!
                                              .articles![index].url);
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
                                    vm.articleResponse!.articles![index]
                                        .urlToImage,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: Text(
                                    vm.articleResponse!.articles![index].title,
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
                                        vm.articleResponse!.articles![index]
                                            .publishedAt,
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
                      }))
          ]);
        }));
  }

  @override
  NewsPageViewModel initViewModel() {
    return NewsPageViewModel();
  }
}
