import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/products_provider.dart';
import '../models/product_sort_type.dart';
import '../providers/cart_selectors.dart';
import '../widgets/product_search_field.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(filteredProductsProvider);
    final cartItemCount = ref.watch(cartItemCountProvider);
    final currentSortType = ref.watch(productSortTypeProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    final allCategories = ref.watch(productCategoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
              ),
              if (cartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints:
                        const BoxConstraints(minWidth: 18, minHeight: 18),
                    child: Text(
                      '$cartItemCount',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: ProductSearchField(),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Усі'),
                  selected: selectedCategory == null,
                  onSelected: (isSelected) {
                    if (isSelected)
                      ref.read(selectedCategoryProvider.notifier).state = null;
                  },
                ),
                const SizedBox(width: 8),
                ...allCategories.map((category) {
                  final isSelected = selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        ref.read(selectedCategoryProvider.notifier).state =
                            selected ? category : null;
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  const Text('Сортувати: ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Спочатку дешевші'),
                    selected: currentSortType == ProductSortType.lowToHigh,
                    onSelected: (selected) {
                      ref.read(productSortTypeProvider.notifier).state =
                          selected
                              ? ProductSortType.lowToHigh
                              : ProductSortType.none;
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Спочатку дорожчі'),
                    selected: currentSortType == ProductSortType.highToLow,
                    onSelected: (selected) {
                      ref.read(productSortTypeProvider.notifier).state =
                          selected
                              ? ProductSortType.highToLow
                              : ProductSortType.none;
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('За алфавітом'),
                    selected: currentSortType == ProductSortType.alphabetical,
                    onSelected: (selected) {
                      ref.read(productSortTypeProvider.notifier).state =
                          selected
                              ? ProductSortType.alphabetical
                              : ProductSortType.none;
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: products.isEmpty
                ? Center(
                    child: Text(
                      'Нічого не знайдено 😕',
                      style:
                          TextStyle(fontSize: 16, color: Colors.grey.shade600),
                    ),
                  )
                : ListView.builder(
                    itemCount: products.length,
                    padding: const EdgeInsets.all(8),
                    itemBuilder: (context, index) {
                      return ProductCard(product: products[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
