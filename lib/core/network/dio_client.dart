import 'package:dio/dio.dart';
class DioClient {
  static Dio createDio(){
    return Dio(
      BaseOptions(
        baseUrl: "https://www.themealdb.com/api/json/v1/1/",
        connectTimeout: const  Duration(seconds: 10),
        receiveTimeout: const  Duration(seconds: 10),
      )
    );
  }
}