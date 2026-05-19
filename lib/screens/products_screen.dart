import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/products_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/cart_counter.dart';
import '../widgets/product_search_field.dart';
import 'cart_screen.dart';

class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(filteredProductsProvider);
    final cartItemCount = ref.watch(cartItemCountProvider);
    final currentSortType = ref.watch(productSortTypeProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    final allCategories =
        ref.watch(productsProvider).map((p) => p.category).toSet().toList();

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
                    MaterialPageRoute(
                      builder: (context) => const CartScreen(),
                    ),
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
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '$cartItemCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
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
                    if (isSelected) {
                      ref.read(selectedCategoryProvider.notifier).state = null;
                    }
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
                  const Text(
                    'Сортувати: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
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
                      final product = products[index];

                      final productCount = ref.watch(
                        cartProvider.select((cart) =>
                            cart.where((p) => p.id == product.id).length),
                      );

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 8),
                        elevation: 2,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: CircleAvatar(
                            radius: 30,
                            backgroundColor:
                                const Color.fromARGB(255, 167, 234, 141),
                            child: Text(
                              product.imageEmoji,
                              style: const TextStyle(fontSize: 32),
                            ),
                          ),
                          title: Text(
                            product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                product.description,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          trailing: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder:
                                (Widget child, Animation<double> animation) {
                              return ScaleTransition(
                                  scale: animation, child: child);
                            },
                            child: productCount == 0
                                ? IconButton(
                                    key: const ValueKey('add_button'),
                                    icon: const Icon(
                                      Icons.add_shopping_cart,
                                      color: Color.fromARGB(255, 14, 107, 21),
                                    ),
                                    onPressed: () {
                                      ref
                                          .read(cartProvider.notifier)
                                          .addProduct(product);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              '${product.name} додано до кошика'),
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
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
