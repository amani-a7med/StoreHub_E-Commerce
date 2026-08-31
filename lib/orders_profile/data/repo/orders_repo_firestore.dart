import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/order_model.dart';

/// Handles writing new orders and reading order history from Firestore.
class OrdersRepoFirestore {
  final _firestore = FirebaseFirestore.instance;
  static const _collection = 'orders';

  Future<void> placeOrder(OrderModel order) async {
    await _firestore.collection(_collection).add(order.toMap());
  }

  Future<List<OrderModel>> getOrdersForUser(String userId) async {
    final snapshot = await _firestore
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => OrderModel.fromMap(doc.id, doc.data()))
        .toList();
  }
}
