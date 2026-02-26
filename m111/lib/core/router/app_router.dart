import 'package:go_router/go_router.dart';
import 'package:m111/features/products/domain/entities/product.dart';
import 'package:m111/features/products/presentation/screens/product_detail_screen.dart';
import 'package:m111/features/products/presentation/screens/product_form_screen.dart';
import 'package:m111/features/products/presentation/screens/products_list_screen.dart';

final goRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const ProductsListScreen(),
    ),
    GoRoute(
      path: '/product/add',
      builder: (context, state) => const ProductFormScreen(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');
        if (id == null) return const ProductsListScreen();
        return ProductDetailScreen(productId: id);
      },
    ),
    GoRoute(
      path: '/product/edit/:id',
      builder: (context, state) {
        final product = state.extra as Product?;
        if (product == null) return const ProductsListScreen();
        return ProductFormScreen(product: product);
      },
    ),
  ],
);
