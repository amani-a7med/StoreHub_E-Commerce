import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:storehub/wishlist/presentation/widgets/wishlist_tile.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_text_styles.dart';
import '../../core/utils/widgets.dart';
import '../cubit/wishlist_cubit.dart';
import '../data/model/wishlist_model.dart';
import '../../cart/cubit/cart_cubit.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  void initState() {
    super.initState();
    context.read<WishlistCubit>().loadWishlist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Wishlist'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocConsumer<WishlistCubit, WishlistState>(
        listener: (context, state) {
          if (state is WishlistError) {
            showAppSnackBar(context, state.message, isError: true);
          }
        },
        builder: (context, state) {
          if (state is WishlistLoading || state is WishlistInitial) {
            return const AppLoader();
          }
          if (state is WishlistError) {
            return AppMessageState(message: state.message);
          }
          final loaded = state as WishlistLoaded;
          if (loaded.items.isEmpty) {
            return const AppMessageState(
              message: 'Your wishlist is empty',
              icon: Icons.favorite_border,
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: loaded.items.length,
            itemBuilder: (context, index) =>
                WishlistTile(item: loaded.items[index]),
          );
        },
      ),
    );
  }
}
