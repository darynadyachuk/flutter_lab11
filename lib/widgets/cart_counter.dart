import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class CartCounter extends ConsumerWidget {
  final Product product;
  final int count;
  final bool isCompact;

  const CartCounter({
    super.key,
    required this.product,
    required this.count,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: isCompact ? Colors.grey.shade100 : Colors.green.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCompact ? Colors.grey.shade300 : Colors.green.shade300,
          width: isCompact ? 1.0 : 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(4),
            icon: Icon(
              isCompact ? Icons.remove_circle_outline : Icons.remove_circle,
              color: Colors.redAccent,
              size: 22,
            ),
            onPressed: () {
              ref.read(cartProvider.notifier).decrementProduct(product.id);
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                '$count',
                key: ValueKey(count),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isCompact ? Colors.black : Colors.green,
                ),
              ),
            ),
          ),
          IconButton(
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(4),
            icon: Icon(
              isCompact ? Icons.add_circle_outline : Icons.add_circle,
              color: Colors.green,
              size: 22,
            ),
            onPressed: () {
              ref.read(cartProvider.notifier).addProduct(product);
            },
          ),
        ],
      ),
    );
  }
}
