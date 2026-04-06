import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  Future<List<Product>> call({required int offset, required int limit}) =>
      repository.getProducts(offset: offset, limit: limit);
}
