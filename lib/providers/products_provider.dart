import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';

final productsProvider = Provider<List<Product>>((ref) {
  return const [
    Product(
      id: '1',
      name: 'Flutter Smartphone',
      description: 'Потужний смартфон для Flutter розробки',
      price: 999.99,
      imageEmoji: '📱',
    ),
    Product(
      id: '2',
      name: 'MacBook Pro',
      description: 'Ноутбук для професійної розробки',
      price: 2499.99,
      imageEmoji: '💻',
    ),
    Product(
      id: '3',
      name: 'Apple Watch',
      description: 'Розумний годинник з Flutter додатком',
      price: 399.99,
      imageEmoji: '⌚',
    ),
    Product(
      id: '4',
      name: 'AirPods Pro',
      description: 'Бездротові навушники для концентрації',
      price: 249.99,
      imageEmoji: '🎧',
    ),
    Product(
      id: '5',
      name: 'iPhone Camera',
      description: 'Професійна камера для тестування UI',
      price: 1299.99,
      imageEmoji: '📷',
    ),
    Product(
      id: '6',
      name: '4K Display',
      description: 'Великий монітор для кодингу та дизайну',
      price: 599.99,
      imageEmoji: '🖥️',
    ),
  ];
});

final totalProductsValueProvider = Provider<double>((ref) {
  final products = ref.watch(productsProvider);
  return products.fold(0.0, (sum, product) => sum + product.price);
});
