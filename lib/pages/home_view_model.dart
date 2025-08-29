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
  ArticleResponse? filteredArticleResponse;
  SourceResponse? sourceResponse;
  CacheHelper cacheHelper = CacheHelper();
  final HomeRepo remoteRepo = RemoteRepo();
  final HomeRepo localRepo = LocalRepo();
  bool isSourcesLoading = false;
  bool isNewsLoading = false;
  String sourceId = "";

  setSource(String source) async {
    sourceId = source;
    notifyListeners();
    await getNews();
  }

  Future<void> getSources(String category) async {
    try {
      isSourcesLoading = true;
      SourceResponse result = await remoteRepo.getSources(category);
      sourceResponse = result;
      sourceId = sourceResponse!.sources![0].id!;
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
      ArticleResponse result = await remoteRepo.getNews(sourceId);
      articleResponse = result;
      cacheHelper.addNews(sourceId, articleResponse!);
      filteredArticleResponse = articleResponse;
    } catch (_) {
      articleResponse = await localRepo.getNews(sourceId);
    } finally {
      isNewsLoading = false;
      notifyListeners();
    }
  }

  void searchArticles(String query) {
  if (articleResponse == null || articleResponse!.articles == null) {
    filteredArticleResponse = ArticleResponse(articles: [], status: "ok", totalResults: 0);
    notifyListeners();
    return;
  }

  if (query.isEmpty) {
    filteredArticleResponse = articleResponse;
  } else {
    final filtered = articleResponse!.articles!
        .where((element) =>
            element.title.toLowerCase().contains(query.toLowerCase()) ||
            (element.description.toLowerCase()).contains(query.toLowerCase()))
        .toList();

    filteredArticleResponse = ArticleResponse(
      articles: filtered,
      status: "ok",
      totalResults: filtered.length,
    );
  }
  notifyListeners();
}


  Future<void> openUrl(String link) async {
    final Uri url = Uri.parse(link);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
