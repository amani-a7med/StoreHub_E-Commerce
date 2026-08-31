import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:storehub/home/Widgets/category_chip.dart';
import 'package:storehub/home/Widgets/product_card.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_text_styles.dart';
import '../../core/utils/widgets.dart';
import '../cubit/products_cubit.dart';
import '../data/model/product_model.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../../wishlist/cubit/wishlist_cubit.dart';
import 'product_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProductsCubit>().loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('StoreHub'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => context.read<ProductsCubit>().search(v),
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<ProductsCubit, ProductsState>(
              builder: (context, state) {
                if (state is ProductsLoading || state is ProductsInitial) {
                  return const AppLoader();
                }
                if (state is ProductsFailure) {
                  return AppMessageState(
                    message: state.message,
                    icon: Icons.wifi_off,
                    onRetry: () => context.read<ProductsCubit>().loadProducts(),
                  );
                }
                final success = state as ProductsSuccess;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 44,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        children: [
                          CategoryChip(
                            label: 'All',
                            selected: success.selectedCategory.isEmpty,
                            onTap: () => context
                                .read<ProductsCubit>()
                                .filterByCategory(''),
                          ),
                          ...success.categories.map((c) => CategoryChip(
                                label: c,
                                selected: success.selectedCategory == c,
                                onTap: () => context
                                    .read<ProductsCubit>()
                                    .filterByCategory(c),
                              )),
                        ],
                      ),
                    ),
                    Expanded(
                      child: success.visibleProducts.isEmpty
                          ? const AppMessageState(
                              message: 'No products found',
                              icon: Icons.search_off,
                            )
                          : GridView.builder(
                              padding: const EdgeInsets.all(12),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.62,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                              ),
                              itemCount: success.visibleProducts.length,
                              itemBuilder: (context, index) {
                                return ProductCard(
                                    product: success.visibleProducts[index]);
                              },
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
