import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

class MealApi {
  static const String baseUrl = "https://www.themealdb.com/api/json/v1/1";

  static const String cacheCategories = "cache_meal_categories";

  static Future<List<Product>> getCachedCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(cacheCategories);

    if (data == null) return [];

    final list = jsonDecode(data);
    return (list as List).map((e) => Product.fromJson(e)).toList();
  }

  static Future<void> preloadCategories() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl/categories.php"));
      if (res.statusCode != 200) return;

      final jsonBody = jsonDecode(res.body);
      final list = jsonBody["categories"];

      final prefs = await SharedPreferences.getInstance();
      prefs.setString(cacheCategories, jsonEncode(list));
    } catch (_) {}
  }

  static Future<List<Product>> getMeals(String category) async {
    final res = await http.get(Uri.parse("$baseUrl/filter.php?c=$category"));

    if (res.statusCode != 200) return [];

    final body = jsonDecode(res.body);

    return (body["meals"] as List).map((e) => Product.fromJson(e)).toList();
  }

  static Future<Product?> getMealDetail(String idMeal) async {
    final res = await http.get(Uri.parse("$baseUrl/lookup.php?i=$idMeal"));

    if (res.statusCode != 200) return null;

    final body = jsonDecode(res.body);

    return Product.fromJson(body["meals"][0]);
  }
}
