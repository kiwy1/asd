import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:m111/features/products/presentation/providers/catalog_state_provider.dart';

class CategoriesChipList extends ConsumerWidget {
  const CategoriesChipList({
    super.key,
    required this.categories,
  });

  final List<String> categories;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length + 1,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            final isAll = selectedCategory == null;
            return FilterChip(
              label: const Text('All'),
              selected: isAll,
              onSelected: (selected) => ref.read(selectedCategoryProvider.notifier).state = null,
            );
          }
          final category = categories[index - 1];
          final isSelected = selectedCategory == category;
          return FilterChip(
            label: Text(_formatCategory(category)),
            selected: isSelected,
            onSelected: (selected) =>
                ref.read(selectedCategoryProvider.notifier).state = category,
          );
        },
      ),
    );
  }

  String _formatCategory(String category) {
    return category
        .split(' ')
        .map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
