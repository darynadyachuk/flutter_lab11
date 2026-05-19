import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';

enum ProductSortType {
  none,
  lowToHigh,
  highToLow,
  alphabetical,
}

final productsProvider = Provider<List<Product>>((ref) {
  return const [
    Product(
        id: '1',
        name: 'Flutter Smartphone',
        description: 'Потужний смартфон для Flutter розробки',
        price: 999.99,
        imageEmoji: '📱',
        category: 'Гаджети'),
    Product(
        id: '2',
        name: 'MacBook Pro',
        description: 'Ноутбук для професійної розробки',
        price: 2499.99,
        imageEmoji: '💻',
        category: 'Гаджети'),
    Product(
        id: '3',
        name: 'Apple Watch',
        description: 'Розумний годинник з Flutter додатком',
        price: 399.99,
        imageEmoji: '⌚',
        category: 'Гаджети'),
    Product(
        id: '4',
        name: 'AirPods Pro',
        description: 'Бездротові навушники для концентрації',
        price: 249.99,
        imageEmoji: '🎧',
        category: 'Аксесуари'),
    Product(
        id: '5',
        name: 'iPhone Camera',
        description: 'Професіййна камера для тестування UI',
        price: 1299.99,
        imageEmoji: '📷',
        category: 'Аксесуари'),
    Product(
        id: '6',
        name: '4K Display',
        description: 'Великий монітор для кодингу та дизайну',
        price: 599.99,
        imageEmoji: '🖥️',
        category: 'Аксесуари'),
  ];
});

final productSortTypeProvider =
    StateProvider<ProductSortType>((ref) => ProductSortType.none);
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredProductsProvider = Provider<List<Product>>((ref) {
  final products = ref.watch(productsProvider);
  final sortType = ref.watch(productSortTypeProvider);
  final selectedCategory = ref.watch(selectedCategoryProvider);
  final searchQuery = ref.watch(searchQueryProvider).trim().toLowerCase();

  List<Product> result = products;

  if (selectedCategory != null) {
    result = result
        .where((product) => product.category == selectedCategory)
        .toList();
  }

  if (searchQuery.isNotEmpty) {
    result = result
        .where((product) => product.name.toLowerCase().contains(searchQuery))
        .toList();
  }

  switch (sortType) {
    case ProductSortType.lowToHigh:
      return List.from(result)..sort((a, b) => a.price.compareTo(b.price));
    case ProductSortType.highToLow:
      return List.from(result)..sort((a, b) => b.price.compareTo(a.price));
    case ProductSortType.alphabetical:
      return List.from(result)
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    case ProductSortType.none:
    default:
      return result;
  }
});

final totalProductsValueProvider = Provider<double>((ref) {
  final products = ref.watch(productsProvider);
  return products.fold(0.0, (sum, product) => sum + product.price);
});
