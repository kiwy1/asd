import 'package:flutter/material.dart';
import '../models/category.dart';
import '../database/database_helper.dart';

class CategoryTree extends StatefulWidget {
  final ValueChanged<int?> onCategorySelected;
  final int? selectedCategoryId;

  const CategoryTree({
    super.key,
    required this.onCategorySelected,
    this.selectedCategoryId,
  });

  @override
  State<CategoryTree> createState() => _CategoryTreeState();
}

class _CategoryTreeState extends State<CategoryTree> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<Map<String, dynamic>> _categoryHierarchy = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCategoryHierarchy();
  }

  Future<void> _loadCategoryHierarchy() async {
    setState(() => _isLoading = true);
    final hierarchy = await _dbHelper.getCategoryHierarchy(null);
    setState(() {
      _categoryHierarchy = hierarchy;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.clear_all),
          title: const Text('All Categories'),
          selected: widget.selectedCategoryId == null,
          onTap: () => widget.onCategorySelected(null),
        ),
        const Divider(),
        ..._buildCategoryTree(),
      ],
    );
  }

  List<Widget> _buildCategoryTree() {
    final widgets = <Widget>[];
    
    for (final item in _categoryHierarchy) {
      final level = item['level'] as int;
      final categoryId = item['id'] as int;
      final name = item['name'] as String;
      final icon = item['icon'] as String;
      final productCount = item['product_count'] as int;
      
      widgets.add(
        Padding(
          padding: EdgeInsets.only(left: level * 16.0),
          child: ListTile(
            leading: Icon(_getIconData(icon)),
            title: Text(name),
            trailing: Chip(
              label: Text('$productCount'),
              backgroundColor: Colors.blue.shade100,
            ),
            selected: widget.selectedCategoryId == categoryId,
            onTap: () => widget.onCategorySelected(categoryId),
          ),
        ),
      );
    }
    
    return widgets;
  }

  IconData _getIconData(String iconName) {
    final iconMap = {
      'category': Icons.category,
      'electronics': Icons.devices,
      'laptop': Icons.laptop,
      'phone': Icons.phone_android,
      'tablet': Icons.tablet,
      'clothing': Icons.checkroom,
      'men': Icons.man,
      'women': Icons.woman,
      'kids': Icons.child_care,
      'home': Icons.home,
      'furniture': Icons.chair,
      'kitchen': Icons.kitchen,
      'books': Icons.book,
      'sports': Icons.sports_soccer,
      'toys': Icons.toys,
      'beauty': Icons.spa,
      'food': Icons.fastfood,
    };
    
    return iconMap[iconName] ?? Icons.category;
  }
}
