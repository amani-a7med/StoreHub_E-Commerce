import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/model/order_model.dart';
import '../data/repo/orders_repo_firestore.dart';
import '../../cart/data/model/cart_model.dart';
import '../../cart/data/repo/cart_repo_db.dart';

part 'orders_state.dart';

/// Owns the checkout flow: takes whatever is currently in the Sqflite cart,
/// writes an order document to Firestore, then clears the local cart table.
class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepoFirestore _ordersRepo;
  final CartRepoDb _cartRepo;

  OrdersCubit(this._ordersRepo, this._cartRepo) : super(OrdersInitial());

  Future<void> placeOrder({
    required String userId,
    required List<CartItemModel> cartItems,
    required String address,
  }) async {
    emit(OrdersLoading());
    try {
      final total = cartItems.fold(0.0, (sum, i) => sum + i.subtotal);

      final order = OrderModel(
        id: '',
        userId: userId,
        items: cartItems
            .map((c) => OrderItemModel(
                id: c.id, title: c.title, price: c.price, quantity: c.quantity))
            .toList(),
        total: total,
        address: address,
        timestamp: DateTime.now(),
      );

      await _ordersRepo.placeOrder(order);
      await _cartRepo.clearCart(); // step 4 of checkout flow

      emit(OrderPlaced());
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }

  Future<void> loadOrderHistory(String userId) async {
    emit(OrdersLoading());
    try {
      final orders = await _ordersRepo.getOrdersForUser(userId);
      emit(OrdersLoaded(orders));
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
}
