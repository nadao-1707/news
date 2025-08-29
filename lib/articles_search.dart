// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/articles_search_view_model.dart';
import 'package:news/base.dart';
import 'package:news/pages/home_view_model.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;

class ArticlesSearch extends StatefulWidget {
  static const String routeName = "Search";

  const ArticlesSearch({super.key});

  @override
  State<ArticlesSearch> createState() => _ArticlesSearchState();
}

class _ArticlesSearchState
    extends BaseView<ArticlesSearch, ArticlesSearchViewModel>
    implements NewsPageConnector {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: ChangeNotifierProvider<ArticlesSearchViewModel>(
              create: (_) => vm..search(),
              child: Consumer<ArticlesSearchViewModel>(
                  builder: (context, value, child) {
                if (value.isNewsLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (value.articleResponse == null) {
                  return Center(
                      child:
                          Text("No news articles available for this source"));
                }
                return Column(
                  children: [
                    TextField(
                        onChanged: (key) {
                          value.setKeyword(key);
                        },
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: "Search articles...",
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        )),
                    Expanded(
                      child: ListView.builder(
                          itemCount: value.articleResponse?.articles?.length,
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
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Image.network(
                                              value.articleResponse!
                                                  .articles![index].urlToImage,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 10,
                                            ),
                                            child: Text(
                                              value.articleResponse!
                                                  .articles![index].content,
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
                                              value.openUrl(value
                                                  .articleResponse!
                                                  .articles![index]
                                                  .url);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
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
                                        value.articleResponse!.articles![index]
                                            .urlToImage,
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 10),
                                      child: Text(
                                        value.articleResponse!.articles![index]
                                            .title,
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
                                            value.articleResponse!
                                                .articles![index].publishedAt,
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
                          }),
                    ),
                  ],
                );
              }))),
    );
  }

  @override
  ArticlesSearchViewModel initViewModel() {
    return ArticlesSearchViewModel();
  }
}
