import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storehub/cart/cubit/cart_cubit.dart' show CartCubit;
import 'package:storehub/cart/data/model/cart_model.dart';
import 'package:storehub/core/utils/app_colors.dart';
import 'package:storehub/core/utils/app_text_styles.dart';

class CartTile extends StatelessWidget {
  final CartItemModel item;
  const CartTile({required this.item});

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
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () => context.read<CartCubit>().decrement(item.id),
                ),
                Text('${item.quantity}', style: AppTextStyles.subHeading),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => context.read<CartCubit>().increment(item.id),
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
              onPressed: () => context.read<CartCubit>().remove(item.id),
            ),
          ],
        ),
      ),
    );
  }
}
