import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_text_styles.dart';
import '../../core/utils/widgets.dart';
import '../data/model/product_model.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../../wishlist/cubit/wishlist_cubit.dart';

class ProductDetails extends StatefulWidget {
  final ProductModel product;
  const ProductDetails({super.key, required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int _imageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(product.title, overflow: TextOverflow.ellipsis),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          BlocBuilder<WishlistCubit, WishlistState>(
            builder: (context, state) {
              final inWishlist =
                  context.read<WishlistCubit>().isInWishlist(product.id);
              return IconButton(
                icon: Icon(inWishlist ? Icons.favorite : Icons.favorite_border),
                onPressed: () => context.read<WishlistCubit>().toggleWishlist(
                      id: product.id,
                      title: product.title,
                      price: product.price,
                      thumbnail: product.thumbnail,
                    ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 260,
              child: PageView.builder(
                itemCount: product.images.length,
                onPageChanged: (i) => setState(() => _imageIndex = i),
                itemBuilder: (context, i) => CachedNetworkImage(
                  imageUrl: product.images[i],
                  fit: BoxFit.contain,
                  placeholder: (_, __) => const AppLoader(),
                  errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
                ),
              ),
            ),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  product.images.length,
                  (i) => Container(
                    margin: const EdgeInsets.all(3),
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i == _imageIndex
                          ? AppColors.primary
                          : Colors.grey.shade300,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, style: AppTextStyles.heading),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('\$${product.discountedPrice.toStringAsFixed(2)}',
                          style: AppTextStyles.price.copyWith(fontSize: 22)),
                      if (product.discountPercentage > 0) ...[
                        const SizedBox(width: 8),
                        Text('\$${product.price.toStringAsFixed(2)}',
                            style: AppTextStyles.caption.copyWith(
                                decoration: TextDecoration.lineThrough)),
                        const SizedBox(width: 8),
                        Text(
                          '-${product.discountPercentage.toStringAsFixed(0)}%',
                          style: const TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(product.rating.toStringAsFixed(1)),
                      const SizedBox(width: 16),
                      Text('Stock: ${product.stock}',
                          style: AppTextStyles.caption),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Description', style: AppTextStyles.subHeading),
                  const SizedBox(height: 6),
                  Text(product.description, style: AppTextStyles.body),
                  const SizedBox(height: 24),
                  Text('Reviews (${product.reviews.length})',
                      style: AppTextStyles.subHeading),
                  const SizedBox(height: 8),
                  if (product.reviews.isEmpty)
                    const Text('No reviews yet', style: AppTextStyles.caption)
                  else
                    ...product.reviews.map((r) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(r.reviewerName,
                                        style: AppTextStyles.subHeading),
                                    Row(
                                      children: List.generate(
                                        5,
                                        (i) => Icon(
                                          i < r.rating
                                              ? Icons.star
                                              : Icons.star_border,
                                          size: 14,
                                          color: Colors.amber,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(r.comment, style: AppTextStyles.body),
                              ],
                            ),
                          ),
                        )),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: PrimaryButton(
          label: 'Add to cart',
          onPressed: () {
            context.read<CartCubit>().addToCart(
                  id: product.id,
                  title: product.title,
                  price: product.discountedPrice,
                  thumbnail: product.thumbnail,
                );
            showAppSnackBar(context, 'Added to cart');
          },
        ),
      ),
    );
  }
}
