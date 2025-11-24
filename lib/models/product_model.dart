class Product {
  final String id;
  final String title;
  final String subtitle;
  final String image;
  final double price;
  final Map<String, dynamic> raw;

  Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.price,
    required this.raw,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id:
          (json["id"] ??
                  json["idMeal"] ??
                  json["idCategory"] ??
                  json["head"] ??
                  "")
              .toString(),
      title: json["title"] ?? json["strMeal"] ?? json["strCategory"] ?? "",
      subtitle:
          json["category"] ??
          json["strArea"] ??
          json["strCategoryDescription"] ??
          json["gameSeries"] ??
          "",
      image:
          json["image"] ??
          json["strMealThumb"] ??
          json["strCategoryThumb"] ??
          "",
      price: double.tryParse(json["price"]?.toString() ?? "0") ?? 0,
      raw: json,
    );
  }
}
