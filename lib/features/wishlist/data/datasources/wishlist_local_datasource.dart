import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../products/domain/entities/product.dart';

abstract class WishlistLocalDataSource {
  Future<List<Product>> getWishlist();
  Future<void> addToWishlist(Product product);
  Future<void> removeFromWishlist(int productId);
}

class WishlistLocalDataSourceImpl implements WishlistLocalDataSource {
  final SharedPreferences prefs;
  static const String _key = 'wishlist';

  WishlistLocalDataSourceImpl({required this.prefs});

  @override
  Future<List<Product>> getWishlist() async {
    final jsonStr = prefs.getString(_key);
    if (jsonStr == null) return [];

    final List<dynamic> jsonList = json.decode(jsonStr) as List<dynamic>;
    return jsonList
        .map((item) => Product(
              id: item['id'] as int,
              title: item['title'] as String,
              price: (item['price'] as num).toDouble(),
              description: item['description'] as String? ?? '',
              images: List<String>.from(item['images'] as List),
              categoryName: item['categoryName'] as String? ?? '',
            ))
        .toList();
  }

  @override
  Future<void> addToWishlist(Product product) async {
    final wishlist = await getWishlist();
    if (wishlist.any((p) => p.id == product.id)) return;
    wishlist.add(product);
    await _save(wishlist);
  }

  @override
  Future<void> removeFromWishlist(int productId) async {
    final wishlist = await getWishlist();
    wishlist.removeWhere((p) => p.id == productId);
    await _save(wishlist);
  }

  Future<void> _save(List<Product> wishlist) async {
    final jsonList = wishlist
        .map((p) => {
              'id': p.id,
              'title': p.title,
              'price': p.price,
              'description': p.description,
              'images': p.images,
              'categoryName': p.categoryName,
            })
        .toList();
    await prefs.setString(_key, json.encode(jsonList));
  }
}
