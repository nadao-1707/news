import 'package:news/api/cache_helper.dart';
import 'package:news/api/home_repo.dart';
import 'package:news/api/repos.dart';
import 'package:news/base.dart';
import 'package:news/models/article_model.dart';
import 'package:news/models/source_model.dart';
import 'package:url_launcher/url_launcher.dart';

abstract class NewsPageConnector extends BaseConnector {}

class NewsPageViewModel extends BaseViewModel<NewsPageConnector> {
  ArticleResponse? articleResponse;
  SourceResponse? sourceResponse;
  CacheHelper cacheHelper = CacheHelper();
  final HomeRepo remoteRepo = RemoteRepo();
  final HomeRepo localRepo = LocalRepo();
  bool isSourcesLoading = false;
  bool isNewsLoading=false;
  String sourceName = "";

  setSource(String source) async {
    sourceName = source;
    notifyListeners();
    await getNews();
  }

  Future<void> getSources(String category) async {
    try {
      isSourcesLoading = true;
      SourceResponse result = await remoteRepo.getSources(category);
      sourceResponse = result;
      sourceName = sourceResponse!.sources![0].name!;
      await getNews();
      await cacheHelper.addSources(category, sourceResponse!);
    } catch (_) {
      sourceResponse = await localRepo.getSources(category);
    } finally {
      isSourcesLoading = false;
      notifyListeners();
    }
  }

  Future<void> getNews() async {
    try {
      isNewsLoading = true;
      ArticleResponse result = await remoteRepo.getNews(sourceName);
      articleResponse = result;
      cacheHelper.addNews(sourceName, articleResponse!);
    } catch (_) {
      articleResponse = await localRepo.getNews(sourceName);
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
