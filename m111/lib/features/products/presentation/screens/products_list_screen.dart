import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:m111/core/utils/failure.dart';
import 'package:m111/core/widgets/product_card_shimmer.dart';
import 'package:m111/features/products/domain/entities/product.dart';
import 'package:m111/features/products/presentation/providers/catalog_state_provider.dart';
import 'package:m111/features/products/presentation/providers/products_provider.dart';
import 'package:m111/features/products/presentation/widgets/categories_chip_list.dart';
import 'package:m111/features/products/presentation/widgets/product_card.dart';
import 'package:m111/features/products/presentation/widgets/sort_dropdown.dart';

class ProductsListScreen extends ConsumerWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final sortOption = ref.watch(sortOptionProvider);

    final productsAsync = selectedCategory != null
        ? ref.watch(productsByCategoryProvider(selectedCategory))
        : ref.watch(productsProvider);

    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Catalog'),
        actions: const [SortDropdown()],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          categoriesAsync.when(
            data: (result) => result.when(
              success: (categories) => CategoriesChipList(categories: categories),
              failure: (_) => const SizedBox.shrink(),
            ),
            loading: () => const SizedBox(height: 44),
            error: (error, stackTrace) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: productsAsync.when(
              data: (result) => result.when(
                success: (products) {
                  final sorted = _sortProducts(products, sortOption);
                  return _ProductGrid(
                    products: sorted,
                    onProductTap: (p) => context.push('/product/${p.id}'),
                  );
                },
                failure: (failure) => _ErrorView(failure: failure),
              ),
              loading: () => const _ShimmerGrid(),
              error: (e, stackTrace) => _ErrorView(
                failure: Failure.unknown(message: e.toString()),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/product/add'),
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Product> _sortProducts(List<Product> products, SortOption option) {
    final list = List<Product>.from(products);
    switch (option) {
      case SortOption.none:
        return list;
      case SortOption.priceAsc:
        list.sort((a, b) => a.price.compareTo(b.price));
        return list;
      case SortOption.priceDesc:
        list.sort((a, b) => b.price.compareTo(a.price));
        return list;
      case SortOption.ratingDesc:
        list.sort((a, b) {
          final rA = a.rating?.rate ?? 0.0;
          final rB = b.rating?.rate ?? 0.0;
          return rB.compareTo(rA);
        });
        return list;
    }
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({
    required this.products,
    required this.onProductTap,
  });

  final List<Product> products;
  final void Function(Product) onProductTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.55,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              onTap: () => onProductTap(product),
            );
          },
        );
      },
    );
  }
}

class _ShimmerGrid extends StatelessWidget {
  const _ShimmerGrid();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.55,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: 12,
          itemBuilder: (context, index) => const ProductCardShimmer(),
        );
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) {
    final message = switch (failure) {
      ServerFailure(:final message) => message ?? 'Server error',
      NetworkFailure(:final message) => message ?? 'No internet connection',
      UnknownFailure(:final message) => message ?? 'Something went wrong',
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
