import '../../domain/entities/product.dart';

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final List<String> images;
  final String categoryName;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.images,
    required this.categoryName,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final category = json['category'] as Map<String, dynamic>?;
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      images: _parseImages(json['images'] as List<dynamic>),
      categoryName: category?['name'] as String? ?? '',
    );
  }

  static List<String> _parseImages(List<dynamic> images) {
    return images
        .map((img) {
          String url = img.toString();
          // API sometimes returns malformed image URLs with extra brackets/quotes
          url = url.replaceAll(RegExp(r'[\[\]"\\]'), '').trim();
          if (url.isEmpty || !url.startsWith('http')) return '';
          return url;
        })
        .where((url) => url.isNotEmpty)
        .toList();
  }

  Product toEntity() => Product(
        id: id,
        title: title,
        price: price,
        description: description,
        images: images,
        categoryName: categoryName,
      );
}
