import 'package:hive_flutter/hive_flutter.dart';
import 'package:news/models/article_model.dart';
import 'package:news/models/source_model.dart';


class CacheHelper {
  static const String sourceBox="sourceBox";
  static const String newsBox="newsBox";

  Future<Box<SourceResponse>> openSourceBox() async {
    if(!Hive.isBoxOpen(sourceBox)){
      await Hive.openBox<SourceResponse>(sourceBox);
    }
    return Hive.box<SourceResponse>(sourceBox);
  }

  addSources(String category, SourceResponse sources) async {
    Box<SourceResponse> box= await openSourceBox();
    box.put(category,sources);
  }

  Future<SourceResponse> getSources(String category) async {
    Box<SourceResponse> box=await openSourceBox();
    return box.get(category)?? SourceResponse();
  }

  Future<Box<ArticleResponse>> openNewsBox() async {
    if(!Hive.isBoxOpen(newsBox)){
      await Hive.openBox<ArticleResponse>(newsBox);
    }
    return Hive.box<ArticleResponse>(newsBox);
  }

  addNews(String source, ArticleResponse articles) async {
    Box<ArticleResponse> box= await openNewsBox();
    box.put(source,articles);
  }

  Future<ArticleResponse> getNews(String source) async {
    Box<ArticleResponse> box=await openNewsBox();
    return box.get(source)?? ArticleResponse();
  }
}