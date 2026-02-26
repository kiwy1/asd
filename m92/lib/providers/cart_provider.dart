import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../database/database_helper.dart';

class CartProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  
  List<CartItem> _cartItems = [];
  double _total = 0.0;
  bool _isLoading = false;

  List<CartItem> get cartItems => _cartItems;
  double get total => _total;
  int get itemCount => _cartItems.length;
  int get totalQuantity => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  bool get isLoading => _isLoading;
  bool get isEmpty => _cartItems.isEmpty;

  Future<void> loadCart() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _cartItems = await _dbHelper.getCartItems();
      _total = await _dbHelper.getCartTotal();
    } catch (e) {
      debugPrint('Error loading cart: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToCart(int productId, int quantity) async {
    try {
      await _dbHelper.addToCart(productId, quantity);
      await loadCart();
    } catch (e) {
      debugPrint('Error adding to cart: $e');
    }
  }

  Future<void> updateQuantity(int cartItemId, int quantity) async {
    try {
      await _dbHelper.updateCartItemQuantity(cartItemId, quantity);
      await loadCart();
    } catch (e) {
      debugPrint('Error updating quantity: $e');
    }
  }

  Future<void> removeFromCart(int cartItemId) async {
    try {
      await _dbHelper.removeFromCart(cartItemId);
      await loadCart();
    } catch (e) {
      debugPrint('Error removing from cart: $e');
    }
  }

  Future<void> clearCart() async {
    try {
      await _dbHelper.clearCart();
      await loadCart();
    } catch (e) {
      debugPrint('Error clearing cart: $e');
    }
  }

  void incrementQuantity(int cartItemId) {
    final item = _cartItems.firstWhere((item) => item.id == cartItemId);
    updateQuantity(cartItemId, item.quantity + 1);
  }

  void decrementQuantity(int cartItemId) {
    final item = _cartItems.firstWhere((item) => item.id == cartItemId);
    if (item.quantity > 1) {
      updateQuantity(cartItemId, item.quantity - 1);
    } else {
      removeFromCart(cartItemId);
    }
  }
}
