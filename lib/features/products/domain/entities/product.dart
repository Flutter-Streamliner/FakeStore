import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String title;
  final double price;
  final String description;
  final List<String> images;
  final String categoryName;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.images,
    required this.categoryName,
  });

  String get firstImage =>
      images.isNotEmpty ? images.first : 'https://placehold.co/400x400/png';

  double get rating => ((id * 17 % 15) + 30) / 10.0;

  int get reviewCount => (id * 7) % 50 + 5;

  @override
  List<Object?> get props =>
      [id, title, price, description, images, categoryName];
}
