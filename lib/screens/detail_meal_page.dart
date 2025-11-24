import 'package:flutter/material.dart';
import '../services/meal_api.dart';
import '../models/product_model.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailMealPage extends StatelessWidget {
  final String idMeal;

  DetailMealPage({required this.idMeal});

  Future<void> _openYoutube(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "Could not launch $url";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meal Detail")),
      body: FutureBuilder<Product?>(
        future: MealApi.getMealDetail(idMeal),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final m = snapshot.data!;
          final instructions =
              m.raw["strInstructions"] ?? "No description available.";
          final youtubeUrl = m.raw["strYoutube"];

          return SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // FIXED IMAGE (with errorBuilder)
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.network(
                      m.image,
                      height: 240,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 240,
                          color: Colors.grey[300],
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.broken_image,
                            size: 40,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  m.title,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 14),

                Text(instructions, style: TextStyle(fontSize: 14, height: 1.5)),

                SizedBox(height: 24),

                // FIXED YOUTUBE BUTTON
                if (youtubeUrl != null && youtubeUrl.toString().isNotEmpty)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _openYoutube(youtubeUrl);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                      ),
                      child: Text("Watch Tutorial on YouTube"),
                    ),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: null,
                      child: Text("No Tutorial Available"),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
