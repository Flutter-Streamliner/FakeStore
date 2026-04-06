import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';

class WishlistState extends Equatable {
  final List<Product> products;
  final bool isLoading;

  const WishlistState({this.products = const [], this.isLoading = false});

  bool isInWishlist(int productId) => products.any((p) => p.id == productId);

  @override
  List<Object?> get props => [products, isLoading];
}
