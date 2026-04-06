import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';

abstract class WishlistEvent extends Equatable {
  const WishlistEvent();

  @override
  List<Object?> get props => [];
}

class LoadWishlist extends WishlistEvent {}

class ToggleWishlistItem extends WishlistEvent {
  final Product product;

  const ToggleWishlistItem(this.product);

  @override
  List<Object?> get props => [product];
}
