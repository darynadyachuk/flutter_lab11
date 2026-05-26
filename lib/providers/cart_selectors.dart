import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'cart_provider.dart';
import '../models/cart_item.dart';

final uniqueCartItemsProvider = Provider<List<CartItem>>((ref) {
  final cartItems = ref.watch(cartProvider);
  final grouped = <String, CartItem>{};

  for (var product in cartItems) {
    if (grouped.containsKey(product.id)) {
      final current = grouped[product.id]!;
      grouped[product.id] =
          CartItem(product: product, count: current.count + 1);
    } else {
      grouped[product.id] = CartItem(product: product, count: 1);
    }
  }
  return grouped.values.toList();
});

final cartTotalProvider = Provider<double>((ref) {
  final cartItems = ref.watch(cartProvider);
  return cartItems.fold(0.0, (sum, product) => sum + product.price);
});

final cartItemCountProvider = Provider<int>((ref) {
  final cartItems = ref.watch(cartProvider);
  return cartItems.length;
});
