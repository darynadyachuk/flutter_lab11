import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

const String _cartPrefsKey = 'cached_cart_products';

class CartNotifier extends StateNotifier<List<Product>> {
  CartNotifier() : super([]) {
    _loadCart();
  }

  Future<void> _loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? cartJson = prefs.getString(_cartPrefsKey);

      if (cartJson != null) {
        final List<dynamic> decodedList = jsonDecode(cartJson);
        state = decodedList
            .map((item) => Product.fromMap(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      print('Помилка завантаження кошика: $e');
    }
  }

  Future<void> _saveCart(List<Product> currentList) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<Map<String, dynamic>> mapList =
          currentList.map((p) => p.toMap()).toList();
      final String encodedData = jsonEncode(mapList);

      await prefs.setString(_cartPrefsKey, encodedData);
    } catch (e) {
      print('Помилка збереження кошика: $e');
    }
  }

  void addProduct(Product product) {
    state = [...state, product];
    _saveCart(state);
  }

  void decrementProduct(String productId) {
    final index = state.indexWhere((p) => p.id == productId);
    if (index != -1) {
      final updatedList = List<Product>.from(state);
      updatedList.removeAt(index);
      state = updatedList;
      _saveCart(state);
    }
  }

  void removeProduct(String productId) {
    state = state.where((product) => product.id != productId).toList();
    _saveCart(state);
  }

  void clearCart() {
    state = [];
    _saveCart(state);
  }

  bool isInCart(String productId) {
    return state.any((product) => product.id == productId);
  }

  int getProductCount(String productId) {
    return state.where((product) => product.id == productId).length;
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<Product>>((ref) {
  return CartNotifier();
});

final cartTotalProvider = Provider<double>((ref) {
  final cartItems = ref.watch(cartProvider);
  return cartItems.fold(0.0, (sum, product) => sum + product.price);
});

final cartItemCountProvider = Provider<int>((ref) {
  final cartItems = ref.watch(cartProvider);
  return cartItems.length;
});
