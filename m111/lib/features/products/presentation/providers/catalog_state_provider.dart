import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SortOption { none, priceAsc, priceDesc, ratingDesc }

final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final sortOptionProvider = StateProvider<SortOption>((ref) => SortOption.none);
