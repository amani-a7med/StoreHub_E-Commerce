import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:storehub/cart/presentation/Widgets/cart_tile.dart';
import 'package:storehub/cart/presentation/Widgets/checkout_bar.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_text_styles.dart';
import '../../core/utils/widgets.dart';
import '../cubit/cart_cubit.dart';
import '../data/model/cart_model.dart';
import '../../orders_profile/presentation/checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CartCubit>().loadCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {
          if (state is CartError) {
            showAppSnackBar(context, state.message, isError: true);
          }
        },
        builder: (context, state) {
          if (state is CartLoading || state is CartInitial) {
            return const AppLoader();
          }
          if (state is CartError) {
            return AppMessageState(message: state.message, icon: Icons.error);
          }
          final loaded = state as CartLoaded;
          if (loaded.items.isEmpty) {
            return const AppMessageState(
              message: 'Your cart is empty',
              icon: Icons.shopping_cart_outlined,
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: loaded.items.length,
                  itemBuilder: (context, index) =>
                      CartTile(item: loaded.items[index]),
                ),
              ),
              CheckoutBar(loaded: loaded),
            ],
          );
        },
      ),
    );
  }
}
