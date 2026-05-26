import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import 'cart_counter.dart';

class ProductCard extends ConsumerWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productCount = ref.watch(
      cartProvider
          .select((cart) => cart.where((p) => p.id == product.id).length),
    );

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 30,
          backgroundColor: const Color.fromARGB(255, 167, 234, 141),
          child: Text(
            product.imageEmoji,
            style: const TextStyle(fontSize: 32),
          ),
        ),
        title: Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              product.description,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
          ],
        ),
        trailing: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: productCount == 0
              ? IconButton(
                  key: const ValueKey('add_button'),
                  icon: const Icon(
                    Icons.add_shopping_cart,
                    color: Color.fromARGB(255, 14, 107, 21),
                  ),
                  onPressed: () {
                    ref.read(cartProvider.notifier).addProduct(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.name} додано до кошика'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                )
              : CartCounter(
                  key: const ValueKey('counter_block'),
                  product: product,
                  count: productCount,
                  isCompact: false,
                ),
        ),
      ),
    );
  }
}
