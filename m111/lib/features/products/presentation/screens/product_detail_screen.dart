import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:m111/core/utils/failure.dart';
import 'package:m111/features/products/domain/entities/product.dart';
import 'package:m111/features/products/presentation/providers/product_mutations_provider.dart';
import 'package:m111/features/products/presentation/providers/products_provider.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  final int productId;

  @override
  ConsumerState<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  bool _isDeleting = false;

  @override
  Widget build(BuildContext context) {
    final productAsync = ref.watch(productByIdProvider(widget.productId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          productAsync.whenOrNull(
            data: (result) => result.when(
              success: (product) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => context.push('/product/edit/${product.id}', extra: product),
                  ),
                  IconButton(
                    icon: _isDeleting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.delete),
                    onPressed: _isDeleting ? null : () => _confirmDelete(product),
                  ),
                ],
              ),
              failure: (_) => null,
            ),
          ) ?? const SizedBox.shrink(),
        ],
      ),
      body: productAsync.when(
        data: (result) => result.when(
          success: (product) => _ProductDetailContent(product: product),
          failure: (failure) => _ErrorContent(failure: failure),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorContent(
          failure: Failure.unknown(message: e.toString()),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Product'),
        content: Text(
          'Are you sure you want to delete "${product.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isDeleting = true);

    final repo = ref.read(productsRepositoryProvider);
    final mutations = ref.read(productMutationsProvider);

    final result = await repo.deleteProduct(product.id);

    if (!mounted) return;
    setState(() => _isDeleting = false);

    result.when(
      success: (_) {
        mutations.invalidateProducts();
        context.pop();
      },
      failure: (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_failureMessage(failure)),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      },
    );
  }

  String _failureMessage(Failure failure) => switch (failure) {
        ServerFailure(:final message) => message ?? 'Failed to delete',
        NetworkFailure(:final message) =>
          message ?? 'No internet connection',
        UnknownFailure(:final message) => message ?? 'Something went wrong',
      };
}

class _ProductDetailContent extends StatelessWidget {
  const _ProductDetailContent({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: CachedNetworkImage(
              imageUrl: product.image,
              fit: BoxFit.contain,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => const Icon(
                Icons.image_not_supported,
                size: 64,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                if (product.rating != null) ...[
                  Row(
                    children: [
                      ...List.generate(5, (i) {
                        final filled = i < product.rating!.rate.floor();
                        return Icon(
                          filled ? Icons.star : Icons.star_border,
                          size: 24,
                          color: Colors.amber[700],
                        );
                      }),
                      const SizedBox(width: 8),
                      Text(
                        '${product.rating!.rate.toStringAsFixed(1)} (${product.rating!.count} reviews)',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
                Text(
                  product.description,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    product.category,
                    style: theme.textTheme.labelLarge,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorContent extends StatelessWidget {
  const _ErrorContent({required this.failure});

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
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
