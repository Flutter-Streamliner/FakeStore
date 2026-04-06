import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource dataSource;

  ProductRepositoryImpl({required this.dataSource});

  @override
  Future<List<Product>> getProducts(
      {required int offset, required int limit}) async {
    final models = await dataSource.getProducts(offset: offset, limit: limit);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Product> getProduct(int id) async {
    final model = await dataSource.getProduct(id);
    return model.toEntity();
  }
}
