import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/wishlist_local_datasource.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final WishlistLocalDataSource dataSource;

  WishlistBloc({required this.dataSource}) : super(const WishlistState()) {
    on<LoadWishlist>(_onLoadWishlist);
    on<ToggleWishlistItem>(_onToggleWishlistItem);
  }

  Future<void> _onLoadWishlist(
    LoadWishlist event,
    Emitter<WishlistState> emit,
  ) async {
    emit(WishlistState(products: state.products, isLoading: true));
    final products = await dataSource.getWishlist();
    emit(WishlistState(products: products));
  }

  Future<void> _onToggleWishlistItem(
    ToggleWishlistItem event,
    Emitter<WishlistState> emit,
  ) async {
    if (state.isInWishlist(event.product.id)) {
      await dataSource.removeFromWishlist(event.product.id);
    } else {
      await dataSource.addToWishlist(event.product);
    }
    final products = await dataSource.getWishlist();
    emit(WishlistState(products: products));
  }
}
