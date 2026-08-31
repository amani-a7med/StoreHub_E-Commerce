import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:storehub/core/utils/app_text_styles.dart';
import 'package:storehub/orders_profile/data/model/order_model.dart';

class OrderTile extends StatelessWidget {
  final OrderModel order;
  const OrderTile({required this.order});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, yyyy - hh:mm a').format(order.timestamp);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text('Order #${order.id.substring(0, 6)}',
            style: AppTextStyles.subHeading),
        subtitle: Text(dateStr, style: AppTextStyles.caption),
        trailing: Text('\$${order.total.toStringAsFixed(2)}',
            style: AppTextStyles.price),
        children: order.items
            .map((item) => ListTile(
                  dense: true,
                  title: Text(item.title),
                  trailing: Text('x${item.quantity}'),
                  subtitle: Text('\$${item.price.toStringAsFixed(2)} each'),
                ))
            .toList(),
      ),
    );
  }
}
