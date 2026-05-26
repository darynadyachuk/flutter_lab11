import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../models/product_sort_type.dart';
import '../data/mock_products.dart';

final productSortTypeProvider =
    StateProvider<ProductSortType>((ref) => ProductSortType.none);
final selectedCategoryProvider = StateProvider<String?>((ref) => null);
final searchQueryProvider = StateProvider<String>((ref) => '');

final productsProvider = Provider<List<Product>>((ref) {
  return mockProducts;
});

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

final productCategoriesProvider = Provider<List<String>>((ref) {
  final products = ref.watch(productsProvider);
  return products.map((p) => p.category).toSet().toList();
});
