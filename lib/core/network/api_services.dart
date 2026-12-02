import 'package:api_with_elbono/core/network/meal_dm.dart';
import 'package:dio/dio.dart';
class ApiServices {
  final Dio _dio;
  ApiServices(this._dio);
  Future<MealDM> getMeals ()async{
    final response = await _dio.get(
      "filter.php",
      queryParameters: {
        "f": "a",
      },
    );
    final data = response.data;
    return MealDM.fromJson(data);
  }
}