import 'package:flutter/foundation.dart';
import '../db/database_helper.dart';
import '../models/recipe.dart';

class RecipeProvider extends ChangeNotifier {
  List<Recipe> _recipes = [];
  List<Recipe> get recipes => _recipes;

  Future<void> loadRecipes() async {
    _recipes = await DatabaseHelper.instance.getRecipes();
    notifyListeners();
  }

  Future<void> addRecipe(Recipe recipe) async {
    await DatabaseHelper.instance.insertRecipe(recipe);
    await loadRecipes();
  }

  Future<void> updateRecipe(Recipe recipe) async {
    await DatabaseHelper.instance.updateRecipe(recipe);
    await loadRecipes();
  }

  Future<void> deleteRecipe(int id) async {
    await DatabaseHelper.instance.deleteRecipe(id);
    await loadRecipes();
  }
}
