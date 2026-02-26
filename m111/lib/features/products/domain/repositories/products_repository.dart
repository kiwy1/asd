import 'package:m111/core/utils/failure.dart';
import 'package:m111/core/utils/result.dart';
import 'package:m111/features/products/data/models/create_product_dto.dart';
import 'package:m111/features/products/domain/entities/product.dart';

abstract interface class ProductsRepository {
  Future<Result<List<Product>, Failure>> getProducts();
  Future<Result<List<Product>, Failure>> getProductsByCategory(String category);
  Future<Result<List<String>, Failure>> getCategories();
  Future<Result<Product, Failure>> getProductById(int id);
  Future<Result<Product, Failure>> createProduct(CreateProductDto dto);
  Future<Result<Product, Failure>> updateProduct(int id, CreateProductDto dto);
  Future<Result<void, Failure>> deleteProduct(int id);
}
