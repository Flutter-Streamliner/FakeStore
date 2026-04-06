import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts({required int offset, required int limit});
  Future<Product> getProduct(int id);
}
