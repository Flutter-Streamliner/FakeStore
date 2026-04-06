import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products_usecase.dart';
import 'product_list_event.dart';
import 'product_list_state.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final GetProductsUseCase getProductsUseCase;
  static const int _limit = 10;
  int _offset = 0;
  final List<Product> _products = [];
  bool _isFetching = false;

  ProductListBloc({required this.getProductsUseCase})
      : super(ProductListInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<LoadMoreProducts>(_onLoadMoreProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductListState> emit,
  ) async {
    emit(ProductListLoading());
    try {
      _offset = 0;
      _products.clear();
      final products =
          await getProductsUseCase(offset: _offset, limit: _limit);
      _products.addAll(products);
      _offset += products.length;
      emit(ProductListLoaded(
        products: List.from(_products),
        hasMore: products.length == _limit,
      ));
    } on Exception catch (e) {
      emit(ProductListError(e.toString()));
    }
  }

  Future<void> _onLoadMoreProducts(
    LoadMoreProducts event,
    Emitter<ProductListState> emit,
  ) async {
    if (_isFetching) return;
    if (state is! ProductListLoaded) return;
    final currentState = state as ProductListLoaded;
    if (!currentState.hasMore) return;

    _isFetching = true;
    try {
      final products =
          await getProductsUseCase(offset: _offset, limit: _limit);
      _products.addAll(products);
      _offset += products.length;
      emit(ProductListLoaded(
        products: List.from(_products),
        hasMore: products.length == _limit,
      ));
    } on Exception {
      emit(ProductListLoaded(
        products: List.from(_products),
        hasMore: false,
      ));
    } finally {
      _isFetching = false;
    }
  }
}
