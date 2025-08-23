import 'package:news/api/api_manager.dart';

abstract class HomeRepo {
  ApiManager apiManager=ApiManager();

  getSources(String category);
  getNews(String source);
}