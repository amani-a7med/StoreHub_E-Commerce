import 'package:cloud_firestore/cloud_firestore.dart';

class OrderItemModel {
  final int id;
  final String title;
  final double price;
  final int quantity;

  OrderItemModel({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'price': price,
        'quantity': quantity,
      };

  factory OrderItemModel.fromMap(Map<String, dynamic> map) => OrderItemModel(
        id: map['id'] as int,
        title: map['title'] as String,
        price: (map['price'] as num).toDouble(),
        quantity: map['quantity'] as int,
      );
}

class OrderModel {
  final String id; // Firestore doc id
  final String userId;
  final List<OrderItemModel> items;
  final double total;
  final String address;
  final DateTime timestamp;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.address,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'items': items.map((e) => e.toMap()).toList(),
        'total': total,
        'address': address,
        'timestamp': Timestamp.fromDate(timestamp),
      };

  factory OrderModel.fromMap(String id, Map<String, dynamic> map) => OrderModel(
        id: id,
        userId: map['userId'] ?? '',
        items: (map['items'] as List)
            .map((e) => OrderItemModel.fromMap(e as Map<String, dynamic>))
            .toList(),
        total: (map['total'] as num).toDouble(),
        address: map['address'] ?? '',
        timestamp: (map['timestamp'] as Timestamp).toDate(),
      );
}
