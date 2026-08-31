import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storehub/cart/cubit/cart_cubit.dart';
import 'package:storehub/core/utils/app_colors.dart';
import 'package:storehub/core/utils/app_text_styles.dart';
import 'package:storehub/core/utils/widgets.dart';
import 'package:storehub/home/data/model/product_model.dart';
import 'package:storehub/home/presentation/product_details.dart';
import 'package:storehub/wishlist/cubit/wishlist_cubit.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetails(product: product)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(14)),
                    child: CachedNetworkImage(
                      imageUrl: product.thumbnail,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => const AppLoader(),
                      errorWidget: (_, __, ___) =>
                          const Icon(Icons.broken_image),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: BlocBuilder<WishlistCubit, WishlistState>(
                      builder: (context, state) {
                        final inWishlist = context
                            .read<WishlistCubit>()
                            .isInWishlist(product.id);
                        return CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.white70,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: Icon(
                              inWishlist
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: AppColors.primary,
                              size: 18,
                            ),
                            onPressed: () =>
                                context.read<WishlistCubit>().toggleWishlist(
                                      id: product.id,
                                      title: product.title,
                                      price: product.price,
                                      thumbnail: product.thumbnail,
                                    ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.subHeading),
                  const SizedBox(height: 4),
                  Text('\$${product.discountedPrice.toStringAsFixed(2)}',
                      style: AppTextStyles.price),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary),
                  onPressed: () => context.read<CartCubit>().addToCart(
                        id: product.id,
                        title: product.title,
                        price: product.discountedPrice,
                        thumbnail: product.thumbnail,
                      ),
                  child: const Text('Add to cart'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
