import 'package:news/api/repos.dart';
import 'package:news/base.dart';
import 'package:news/models/article_model.dart';
import 'package:url_launcher/url_launcher.dart';

abstract class ArticlesSearchConnector extends BaseConnector{}

class ArticlesSearchViewModel extends BaseViewModel<ArticlesSearchConnector>{
  ArticleResponse? articleResponse=ArticleResponse();
  final RemoteRepo remoteRepo = RemoteRepo();
  bool isNewsLoading = false;
  String keyword="";

  setKeyword(String key){
    keyword=key;
    search();
  }

  Future<void> search() async {
    try {
      isNewsLoading = true;
      ArticleResponse result = await remoteRepo.search(keyword);
      articleResponse = result;
    } catch (e) {
      print(e);
    } finally {
      isNewsLoading = false;
      notifyListeners();
    }
  }

  Future<void> openUrl(String link) async {
    final Uri url = Uri.parse(link);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}