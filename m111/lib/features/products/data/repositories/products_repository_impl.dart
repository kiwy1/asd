import 'package:dio/dio.dart';
import 'package:m111/core/utils/failure.dart';
import 'package:m111/core/utils/result.dart';
import 'package:m111/features/products/data/data_sources/products_api_service.dart';
import 'package:m111/features/products/data/models/create_product_dto.dart';
import 'package:m111/features/products/domain/entities/product.dart';
import 'package:m111/features/products/domain/repositories/products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  ProductsRepositoryImpl(this._api);

  final ProductsApiService _api;

  @override
  Future<Result<List<Product>, Failure>> getProducts() => _handleList(
        _api.getProducts().then((list) => list.map((e) => e.toEntity()).toList()),
      );

  @override
  Future<Result<List<Product>, Failure>> getProductsByCategory(
    String category,
  ) =>
      _handleList(
        _api
            .getProductsByCategory(category)
            .then((list) => list.map((e) => e.toEntity()).toList()),
      );

  @override
  Future<Result<List<String>, Failure>> getCategories() =>
      _handleList(_api.getCategories());

  @override
  Future<Result<Product, Failure>> getProductById(int id) =>
      _handle(_api.getProductById(id).then((m) => m.toEntity()));

  @override
  Future<Result<Product, Failure>> createProduct(CreateProductDto dto) =>
      _handle(_api.createProduct(dto).then((m) => m.toEntity()));

  @override
  Future<Result<Product, Failure>> updateProduct(
    int id,
    CreateProductDto dto,
  ) =>
      _handle(_api.updateProduct(id, dto).then((m) => m.toEntity()));

  @override
  Future<Result<void, Failure>> deleteProduct(int id) =>
      _handle(_api.deleteProduct(id));

  Future<Result<T, Failure>> _handle<T>(Future<T> future) async {
    try {
      final result = await future;
      return Success(result);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.unknown && e.error != null) {
        return FailureResult(
          const Failure.network(message: 'No internet connection'),
        );
      }
      return FailureResult(
        Failure.server(
          message: e.response?.data?.toString() ?? e.message,
          statusCode: e.response?.statusCode,
        ),
      );
    } catch (e) {
      return FailureResult(
        Failure.unknown(message: e.toString()),
      );
    }
  }

  Future<Result<List<T>, Failure>> _handleList<T>(Future<List<T>> future) =>
      _handle(future);
}
