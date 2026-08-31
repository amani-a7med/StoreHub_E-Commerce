import 'package:flutter/material.dart';
import 'package:storehub/cart/cubit/cart_cubit.dart';
import 'package:storehub/core/utils/app_text_styles.dart';
import 'package:storehub/core/utils/widgets.dart';
import 'package:storehub/orders_profile/presentation/checkout_screen.dart';

class CheckoutBar extends StatelessWidget {
  final CartLoaded loaded;
  const CheckoutBar({required this.loaded});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total', style: AppTextStyles.caption),
                  Text('\$${loaded.total.toStringAsFixed(2)}',
                      style: AppTextStyles.price.copyWith(fontSize: 20)),
                ],
              ),
            ),
            SizedBox(
              width: 160,
              child: PrimaryButton(
                label: 'Checkout',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
