import 'package:flutter/material.dart';
import '../data/models/recipe_model.dart';
import '../data/network/api_client.dart';

class RecipeProvider with ChangeNotifier {
  final ApiClient _apiClient = ApiClient();
  List<Recipe> _recipes = [];
  final Set<int> _favs = {};
  bool _isLoading = true;

  List<Recipe> get recipes => _recipes;
  List<Recipe> get favoriteRecipes => _recipes.where((r) => _favs.contains(r.id)).toList();
  bool get isLoading => _isLoading;

  Future<void> fetchRecipes() async {
    _recipes = await _apiClient.getRecipes();
    _isLoading = false;
    notifyListeners();
  }

  bool isFavorite(int id) => _favs.contains(id);
  void toggleFavorite(int id) {
    _favs.contains(id) ? _favs.remove(id) : _favs.add(id);
    notifyListeners();
  }
}