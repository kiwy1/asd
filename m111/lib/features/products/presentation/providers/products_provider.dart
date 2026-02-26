import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:m111/core/utils/result.dart';
import 'package:m111/features/products/domain/entities/product.dart';
import 'package:m111/features/products/domain/repositories/products_repository.dart';

final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  return GetIt.instance<ProductsRepository>();
});

final productsProvider =
    FutureProvider.autoDispose<Result<List<Product>, dynamic>>((ref) async {
  final repo = ref.watch(productsRepositoryProvider);
  return repo.getProducts();
});

final categoriesProvider =
    FutureProvider.autoDispose<Result<List<String>, dynamic>>((ref) async {
  final repo = ref.watch(productsRepositoryProvider);
  return repo.getCategories();
});

final productByIdProvider =
    FutureProvider.autoDispose.family<Result<Product, dynamic>, int>((ref, id) async {
  final repo = ref.watch(productsRepositoryProvider);
  return repo.getProductById(id);
});

final productsByCategoryProvider = FutureProvider.autoDispose
    .family<Result<List<Product>, dynamic>, String>((ref, category) async {
  final repo = ref.watch(productsRepositoryProvider);
  return repo.getProductsByCategory(category);
});
