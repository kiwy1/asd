import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:m111/features/products/presentation/providers/catalog_state_provider.dart';

class SortDropdown extends ConsumerWidget {
  const SortDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sortOption = ref.watch(sortOptionProvider);

    return PopupMenuButton<SortOption>(
      initialValue: sortOption,
      tooltip: 'Sort',
      icon: const Icon(Icons.sort),
      onSelected: (value) =>
          ref.read(sortOptionProvider.notifier).state = value,
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: SortOption.none,
          child: Text('Default'),
        ),
        const PopupMenuItem(
          value: SortOption.priceAsc,
          child: Text('Price: Low to High'),
        ),
        const PopupMenuItem(
          value: SortOption.priceDesc,
          child: Text('Price: High to Low'),
        ),
        const PopupMenuItem(
          value: SortOption.ratingDesc,
          child: Text('Rating'),
        ),
      ],
    );
  }
}
