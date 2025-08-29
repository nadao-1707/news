import 'package:news/api/cache_helper.dart';
import 'package:news/api/end_points.dart';
import 'package:news/api/home_repo.dart';
import 'package:news/models/article_model.dart';
import 'package:news/models/source_model.dart';

class RemoteRepo extends HomeRepo {
  @override
  Future<ArticleResponse> getNews(String source) async {
    final json = await apiManager.getData(EndPoints.news, {
      "sources": source,
    });
    return ArticleResponse.fromJson(json);
  }

  Future<ArticleResponse> search(String keyword) async {
    final json = await apiManager.getData(EndPoints.sources, {
      "q": keyword,
      "searchIn": ["title", "description"]
    });
    return ArticleResponse.fromJson(json);
  }

  @override
  Future<SourceResponse> getSources(String category) async {
    final json = await apiManager.getData(EndPoints.sources, {
      "category": category,
    });
    return SourceResponse.fromJson(json);
  }
}

class LocalRepo extends HomeRepo {
  CacheHelper cacheHelper = CacheHelper();

  @override
  Future<ArticleResponse> getNews(String source) async {
    return await cacheHelper.getNews(source);
  }

  @override
  Future<SourceResponse> getSources(String category) async {
    return await cacheHelper.getSources(category);
  }
}
