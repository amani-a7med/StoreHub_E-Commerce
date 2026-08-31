import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/utils/app_colors.dart';
import '../../core/utils/app_text_styles.dart';
import '../../core/utils/widgets.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../cubit/orders_cubit.dart';
import '../cubit/profile_cubit.dart';
import 'order_history.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final profileState = context.read<ProfileCubit>().state;
    if (profileState is ProfileLoaded) {
      _addressController.text = profileState.profile.address;
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartState = context.watch<CartCubit>().state;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: BlocConsumer<OrdersCubit, OrdersState>(
        listener: (context, state) {
          if (state is OrderPlaced) {
            showAppSnackBar(context, 'Order placed successfully!');
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const OrderHistoryScreen()),
            );
          }
          if (state is OrdersError) {
            showAppSnackBar(context, state.message, isError: true);
          }
        },
        builder: (context, orderState) {
          if (cartState is! CartLoaded || cartState.items.isEmpty) {
            return const AppMessageState(
                message: 'Your cart is empty', icon: Icons.shopping_cart);
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Text('Order Summary',
                        style: AppTextStyles.subHeading),
                    const SizedBox(height: 8),
                    ...cartState.items.map((item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child:
                                      Text('${item.title} x${item.quantity}')),
                              Text('\$${item.subtotal.toStringAsFixed(2)}'),
                            ],
                          ),
                        )),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total', style: AppTextStyles.subHeading),
                        Text('\$${cartState.total.toStringAsFixed(2)}',
                            style: AppTextStyles.price.copyWith(fontSize: 18)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text('Delivery Address',
                        style: AppTextStyles.subHeading),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _addressController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Enter your delivery address',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: PrimaryButton(
                  label: 'Confirm Order',
                  isLoading: orderState is OrdersLoading,
                  onPressed: () {
                    if (_addressController.text.trim().isEmpty) {
                      showAppSnackBar(context, 'Please enter an address',
                          isError: true);
                      return;
                    }
                    final userId = FirebaseAuth.instance.currentUser!.uid;
                    context.read<OrdersCubit>().placeOrder(
                          userId: userId,
                          cartItems: cartState.items,
                          address: _addressController.text.trim(),
                        );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
