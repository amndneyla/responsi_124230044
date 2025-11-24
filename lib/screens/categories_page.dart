import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/product_model.dart';
import '../services/meal_api.dart';
import 'meals_page.dart';

class CategoriesPage extends StatefulWidget {
  @override
  _CategoriesPageState createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  List<Product> categories = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadCachedThenFetch();
  }

  Future<void> _loadCachedThenFetch() async {
    final cached = await MealApi.getCachedCategories();
    if (cached.isNotEmpty) {
      setState(() {
        categories = cached;
        loading = false;
      });
    }

    MealApi.preloadCategories().then((_) async {
      final updated = await MealApi.getCachedCategories();

      if (mounted) {
        setState(() {
          categories = updated;
          loading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Categories")),

      body: loading && categories.isEmpty
          ? Center(child: CircularProgressIndicator()) // sekali saja
          : ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, i) {
                final c = categories[i];

                return ListTile(
                  leading: CachedNetworkImage(
                    imageUrl: c.image,
                    width: 60,
                    placeholder: (_, __) => Container(
                      width: 60,
                      height: 60,
                      color: Colors.grey[300],
                    ),
                  ),
                  title: Text(c.title),
                  subtitle: Text(
                    c.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealsPage(category: c.title),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
