import 'product.dart';

class CartItem {
  final Product product;
  final int count;

  const CartItem({
    required this.product,
    required this.count,
  });

  double get totalProductPrice => product.price * count;
}
