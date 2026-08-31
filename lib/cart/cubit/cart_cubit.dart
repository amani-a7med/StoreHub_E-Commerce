import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/model/cart_model.dart';
import '../data/repo/cart_repo_db.dart';

part 'cart_state.dart';

/// Owns all cart UI-state. Every method re-reads from Sqflite afterwards
/// and emits a fresh CartLoaded so the UI (total, quantities, badge count)
/// always reflects what's actually persisted on disk.
class CartCubit extends Cubit<CartState> {
  final CartRepoDb _repo;

  CartCubit(this._repo) : super(CartInitial());

  Future<void> loadCart() async {
    emit(CartLoading());
    await _refresh();
  }

  Future<void> addToCart({
    required int id,
    required String title,
    required double price,
    required String thumbnail,
  }) async {
    try {
      await _repo.addToCart(
          id: id, title: title, price: price, thumbnail: thumbnail);
      await _refresh();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> increment(int id) async {
    await _repo.updateQuantity(id, 1);
    await _refresh();
  }

  Future<void> decrement(int id) async {
    await _repo.updateQuantity(id, -1);
    await _refresh();
  }

  Future<void> remove(int id) async {
    await _repo.removeFromCart(id);
    await _refresh();
  }

  Future<void> clearCart() async {
    await _repo.clearCart();
    await _refresh();
  }

  bool isInCart(int id) {
    final s = state;
    if (s is CartLoaded) {
      return s.items.any((e) => e.id == id);
    }
    return false;
  }

  Future<void> _refresh() async {
    try {
      final items = await _repo.getCartItems();
      emit(CartLoaded(items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
