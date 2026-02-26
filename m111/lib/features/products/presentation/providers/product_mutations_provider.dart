import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:m111/features/products/presentation/providers/products_provider.dart';

final productMutationsProvider = Provider<ProductMutations>((ref) {
  return ProductMutations(ref);
});

class ProductMutations {
  ProductMutations(this._ref);

  final Ref _ref;

  void invalidateProducts() {
    _ref.invalidate(productsProvider);
    _ref.invalidate(categoriesProvider);
  }

  void invalidateProduct(int id) {
    _ref.invalidate(productByIdProvider(id));
  }
}
