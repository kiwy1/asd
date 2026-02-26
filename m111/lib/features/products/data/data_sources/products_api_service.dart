import 'package:dio/dio.dart';
import 'package:m111/core/constants/api_constants.dart';
import 'package:m111/features/products/data/models/create_product_dto.dart';
import 'package:m111/features/products/data/models/product_model.dart';

class ProductsApiService {
  ProductsApiService(this._dio);

  final Dio _dio;

  Future<List<ProductModel>> getProducts() async {
    final response = await _dio.get<List<dynamic>>(ApiConstants.products);
    return (response.data ?? [])
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<ProductModel>> getProductsByCategory(String category) async {
    final response = await _dio.get<List<dynamic>>(
      ApiConstants.productsByCategory(category),
    );
    return (response.data ?? [])
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<String>> getCategories() async {
    final response = await _dio.get<List<dynamic>>(ApiConstants.categories);
    return (response.data ?? []).map((e) => e.toString()).toList();
  }

  Future<ProductModel> getProductById(int id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConstants.productById(id),
    );
    return ProductModel.fromJson(response.data!);
  }

  Future<ProductModel> createProduct(CreateProductDto dto) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConstants.products,
      data: dto.toJson(),
    );
    return ProductModel.fromJson(response.data!);
  }

  Future<ProductModel> updateProduct(int id, CreateProductDto dto) async {
    final response = await _dio.put<Map<String, dynamic>>(
      ApiConstants.productById(id),
      data: dto.toJson(),
    );
    return ProductModel.fromJson(response.data!);
  }

  Future<void> deleteProduct(int id) async {
    await _dio.delete(ApiConstants.productById(id));
  }
}
