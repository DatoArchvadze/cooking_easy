import 'package:dio/dio.dart';
import '../models/recipe_model.dart';

class ApiClient {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com/'));
  Future<List<Recipe>> getRecipes() async {
    final response = await _dio.get('recipes');
    return (response.data['recipes'] as List).map((j) => Recipe.fromJson(j)).toList();
  }
}