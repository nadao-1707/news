// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:news/api/news_api.dart';
import 'package:news/models/article_model.dart';
import 'package:news/models/source_model.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsPage extends StatelessWidget {
  NewsPage({super.key});

  NewsApi newsApi = NewsApi();

  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        FutureBuilder<SourceResponse>(
          future: newsApi.getSources(),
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
                unselectedLabelStyle: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Color(0xff171717)),
                labelStyle: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Color(0xff171717)),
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
        Expanded(
          child: FutureBuilder(future: newsApi.getNews(), builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text("Something went wrong ${snapshot.error}"));
              }
          
              ArticleResponse? response = snapshot.data;
          
              if (response == null) {
                return Center(child: Text("No articles available"));
              }
          
              return ListView.builder(
                itemCount: response.articles.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff171717))
                    ),
                    child: Column(
                      children: [
                        Image.network(response.articles[index].urlToImage),
                        Text(response.articles[index].title),
                        Text(timeago.format(response.articles[index].publishedAt)),
                      ],
                    ),
                  );
                },
              );
          },),
        )
      ],
    );
  }
}
