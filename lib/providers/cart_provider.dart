import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';

class CartNotifier extends StateNotifier<List<Product>> {
  CartNotifier() : super([]);

  void addProduct(Product product) {
    state = [...state, product];
  }

  void removeProduct(String productId) {
    state = state.where((product) => product.id != productId).toList();
  }

  void clearCart() {
    state = [];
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
