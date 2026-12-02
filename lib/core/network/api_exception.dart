import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  factory ApiException.fromDioException(DioException exception) {
    switch (exception.type) {

      case DioExceptionType.connectionTimeout:
        return ApiException('Connection Timeout');

      case DioExceptionType.receiveTimeout:
        return ApiException('Receive Timeout');

      case DioExceptionType.sendTimeout:
        return ApiException('Send Timeout');

      case DioExceptionType.badResponse:
        return ApiException(
          _handleStatusCode(exception.response?.statusCode),
        );

      case DioExceptionType.connectionError:
        return ApiException('No Internet Connection');

      case DioExceptionType.cancel:
        return ApiException('Request Cancelled');

      case DioExceptionType.badCertificate:
        return ApiException('Bad Certificate');

      case DioExceptionType.unknown:
        return ApiException('Unexpected Error');

      default:
        return ApiException('Something Went Wrong');
    }
  }

  static String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad Request';

      case 401:
        return 'Unauthorized';

      case 403:
        return 'Forbidden';

      case 404:
        return 'Not Found';

      case 500:
        return 'Internal Server Error';

      default:
        return 'Server Error';
    }
  }

  @override
  String toString() => message;
}