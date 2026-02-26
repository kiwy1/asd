import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/category.dart' as models;
import '../models/review.dart';
import '../database/database_helper.dart';

class ProductProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  
  List<Product> _products = [];
  List<models.Category> _categories = [];
  List<Product> _favoriteProducts = [];
  Set<int> _favoriteIds = {};
  
  String _searchQuery = '';
  int? _selectedCategoryId;
  double? _minPrice;
  double? _maxPrice;
  double? _minRating;
  bool? _showOnlyFeatured;
  String _sortBy = 'name';
  bool _sortAsc = true;
  
  bool _isLoading = false;

  List<Product> get products => _products;
  List<models.Category> get categories => _categories;
  List<Product> get favoriteProducts => _favoriteProducts;
  Set<int> get favoriteIds => _favoriteIds;
  
  String get searchQuery => _searchQuery;
  int? get selectedCategoryId => _selectedCategoryId;
  double? get minPrice => _minPrice;
  double? get maxPrice => _maxPrice;
  double? get minRating => _minRating;
  bool? get showOnlyFeatured => _showOnlyFeatured;
  String get sortBy => _sortBy;
  bool get sortAsc => _sortAsc;
  bool get isLoading => _isLoading;

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _products = await _dbHelper.getProducts(
        searchQuery: _searchQuery.isNotEmpty ? _searchQuery : null,
        categoryId: _selectedCategoryId,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        minRating: _minRating,
        isFeatured: _showOnlyFeatured,
        sortBy: _sortBy,
        sortAsc: _sortAsc,
      );
    } catch (e) {
      debugPrint('Error loading products: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadCategories() async {
    try {
      _categories = await _dbHelper.getCategories();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading categories: $e');
    }
  }

  Future<void> loadFavorites() async {
    try {
      _favoriteProducts = await _dbHelper.getFavoriteProducts();
      _favoriteIds = _favoriteProducts.map((p) => p.id!).toSet();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }
  }

  Future<Product?> getProduct(int id) async {
    try {
      return await _dbHelper.getProduct(id);
    } catch (e) {
      debugPrint('Error getting product: $e');
      return null;
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      await _dbHelper.createProduct(product);
      await loadProducts();
    } catch (e) {
      debugPrint('Error adding product: $e');
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await _dbHelper.updateProduct(product);
      await loadProducts();
    } catch (e) {
      debugPrint('Error updating product: $e');
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await _dbHelper.deleteProduct(id);
      await loadProducts();
    } catch (e) {
      debugPrint('Error deleting product: $e');
    }
  }

  Future<void> toggleFavorite(int productId) async {
    try {
      if (_favoriteIds.contains(productId)) {
        await _dbHelper.removeFromFavorites(productId);
        _favoriteIds.remove(productId);
      } else {
        await _dbHelper.addToFavorites(productId);
        _favoriteIds.add(productId);
      }
      await loadFavorites();
    } catch (e) {
      debugPrint('Error toggling favorite: $e');
    }
  }

  bool isFavorite(int productId) {
    return _favoriteIds.contains(productId);
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    loadProducts();
  }

  void setCategory(int? categoryId) {
    _selectedCategoryId = categoryId;
    loadProducts();
  }

  void setPriceRange(double? min, double? max) {
    _minPrice = min;
    _maxPrice = max;
    loadProducts();
  }

  void setMinRating(double? rating) {
    _minRating = rating;
    loadProducts();
  }

  void setShowOnlyFeatured(bool? featured) {
    _showOnlyFeatured = featured;
    loadProducts();
  }

  void setSorting(String sortBy, bool sortAsc) {
    _sortBy = sortBy;
    _sortAsc = sortAsc;
    loadProducts();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategoryId = null;
    _minPrice = null;
    _maxPrice = null;
    _minRating = null;
    _showOnlyFeatured = null;
    _sortBy = 'name';
    _sortAsc = true;
    loadProducts();
  }

  Future<List<Review>> getProductReviews(int productId) async {
    try {
      return await _dbHelper.getProductReviews(productId);
    } catch (e) {
      debugPrint('Error getting reviews: $e');
      return [];
    }
  }

  Future<void> addReview(Review review) async {
    try {
      await _dbHelper.createReview(review);
      await loadProducts();
    } catch (e) {
      debugPrint('Error adding review: $e');
    }
  }
}
