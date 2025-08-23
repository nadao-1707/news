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

  @override
  Future<SourceResponse> getSources(String category) async {
    final json = await apiManager.getData(EndPoints.sources, {
      "category": category,
    });
    return SourceResponse.fromJson(json);
  }
  
}

class localRepo extends HomeRepo {
  @override
  getNews(String source) {
    // TODO: implement getNews
    throw UnimplementedError();
  }

  @override
  getSources(String category) {
    // TODO: implement getSources
    throw UnimplementedError();
  }
  
}