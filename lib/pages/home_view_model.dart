import 'package:news/api/api_manager.dart';
import 'package:news/base.dart';
import 'package:news/models/article_model.dart';
import 'package:news/api/constants.dart';
import 'package:news/api/end_points.dart';
import 'package:news/models/source_model.dart';
import 'package:url_launcher/url_launcher.dart';

abstract class NewsPageConnector extends BaseConnector {
  loadSource();
}

class NewsPageViewModel extends BaseViewModel<NewsPageConnector>  {
  late ApiManager apiManager;
  

  NewsPageViewModel() {
    apiManager = ApiManager();
  }

  Future<SourceResponse> getSources(String category) async {
    final json = await apiManager.getData(EndPoints.sources, {
      "category": category,
    });
    return SourceResponse.fromJson(json);
  }

  Future<ArticleResponse> getNews(String source) async {
    final json = await apiManager.getData(EndPoints.news, {
      "sources": source,
    });
    return ArticleResponse.fromJson(json);
  }

  Future<void> openUrl(String link) async {
    final Uri url = Uri.parse(link);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  
}
