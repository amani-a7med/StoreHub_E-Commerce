import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storehub/cart/cubit/cart_cubit.dart';
import 'package:storehub/core/utils/app_colors.dart';
import 'package:storehub/core/utils/app_text_styles.dart';
import 'package:storehub/wishlist/cubit/wishlist_cubit.dart';
import 'package:storehub/wishlist/data/model/wishlist_model.dart';

class WishlistTile extends StatelessWidget {
  final WishlistItemModel item;
  const WishlistTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: item.thumbnail,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.subHeading),
                  const SizedBox(height: 4),
                  Text('\$${item.price.toStringAsFixed(2)}',
                      style: AppTextStyles.price),
                ],
              ),
            ),
            IconButton(
              icon:
                  const Icon(Icons.add_shopping_cart, color: AppColors.primary),
              onPressed: () => context.read<CartCubit>().addToCart(
                    id: item.id,
                    title: item.title,
                    price: item.price,
                    thumbnail: item.thumbnail,
                  ),
            ),
            IconButton(
              icon: const Icon(Icons.favorite, color: AppColors.error),
              onPressed: () => context.read<WishlistCubit>().toggleWishlist(
                    id: item.id,
                    title: item.title,
                    price: item.price,
                    thumbnail: item.thumbnail,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
