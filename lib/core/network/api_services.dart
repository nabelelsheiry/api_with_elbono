import 'package:api_with_elbono/core/network/category_dm.dart';
import 'package:api_with_elbono/core/network/meal_dm.dart';
import 'package:dio/dio.dart';

class ApiServices {
  final Dio _dio;

  ApiServices(this._dio);

  Future<List<Meals>> getMeals(String category) async {
    final response = await _dio.get(
      'filter.php',
      queryParameters: {
        'c': category,
      },
    );

    final data = response.data;


    final meals = data['meals'];

    if (meals is! List) {
      throw const FormatException('Expected meals to be a list');
    }

    return meals
        .map((meal) => Meals.fromJson(meal as Map<String, dynamic>))
        .toList();
  }

  Future<List<Categories>> getCategories() async {
    final response = await _dio.get('categories.php');

    final data = response.data;
    if (data is! Map<String, dynamic>) {
      throw const FormatException(
        'Unexpected response format while loading categories',
      );
    }

    final categoryDm = CategoryDM.fromJson(data);
    return categoryDm.categories ?? [];
  }
}