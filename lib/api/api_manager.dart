import 'package:dio/dio.dart';
import 'package:news/api/auth_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class ApiManager {
  late Dio dio;

  ApiManager() {
    dio = Dio();
    dio.options.baseUrl = "https://newsapi.org";
    dio.interceptors
      ..add(TalkerDioLogger(settings: const TalkerDioLoggerSettings()))
      ..add(AuthInterceptor());
  }

  dynamic getData(String endPoint, Map<String, dynamic> params) async {
    Response response = await dio.get(endPoint, queryParameters: params);
    return response.data;
  }
}
