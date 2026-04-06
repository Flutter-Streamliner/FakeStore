import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts(
      {required int offset, required int limit});
  Future<ProductModel> getProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ProductModel>> getProducts({
    required int offset,
    required int limit,
  }) async {
    final response = await dio.get(
      ApiEndpoints.products,
      queryParameters: {'offset': offset, 'limit': limit},
    );

    return (response.data as List<dynamic>)
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ProductModel> getProduct(int id) async {
    final response = await dio.get('${ApiEndpoints.products}/$id');
    return ProductModel.fromJson(response.data as Map<String, dynamic>);
  }
}
