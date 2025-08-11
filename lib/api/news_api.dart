import 'package:news/api/api_manager.dart';
import 'package:news/models/article_model.dart';
import 'package:news/models/source_model.dart';

class NewsApi {
  late ApiManager apiManager;

  NewsApi(){
    apiManager=ApiManager();
  }

  Future<SourceResponse> getSources() async {
    final json= await apiManager.getData("/v2/top-headlines/sources", {"apiKey":"1498f9855d824142b271eac4e3cd7e38"});
    return SourceResponse.fromJson(json);
  }

  Future<ArticleResponse> getNews() async {
    final json= await apiManager.getData("/v2/everything", {"apiKey":"1498f9855d824142b271eac4e3cd7e38","sources":"abc-news"});
    return ArticleResponse.fromJson(json);
  }
}