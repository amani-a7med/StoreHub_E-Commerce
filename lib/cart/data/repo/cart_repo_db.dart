import '../../../core/database/database_helper.dart';
import '../model/cart_model.dart';

/// All Cart persistence goes through Sqflite via DatabaseHelper.
/// This repo works 100% offline - no network calls here at all.
class CartRepoDb {
  final _db = DatabaseHelper.instance;
  static const _table = DatabaseHelper.cartTable;

  Future<List<CartItemModel>> getCartItems() async {
    final rows = await _db.getAllRows(_table);
    return rows.map((r) => CartItemModel.fromMap(r)).toList();
  }

  /// Adds a product to the cart. If it already exists, increments quantity.
  Future<void> addToCart({
    required int id,
    required String title,
    required double price,
    required String thumbnail,
  }) async {
    final existing = await _db.getRowById(_table, id);

    if (existing != null) {
      final newQty = (existing['quantity'] as int) + 1;
      await _db.updateRow(_table, id, {'quantity': newQty});
    } else {
      await _db.insertRow(_table, {
        'id': id,
        'title': title,
        'price': price,
        'thumbnail': thumbnail,
        'quantity': 1,
      });
    }
  }

  /// Increases/decreases quantity by [delta]. Removes the row if it hits 0.
  Future<void> updateQuantity(int id, int delta) async {
    final existing = await _db.getRowById(_table, id);
    if (existing == null) return;

    final newQty = (existing['quantity'] as int) + delta;
    if (newQty <= 0) {
      await _db.deleteRow(_table, id);
    } else {
      await _db.updateRow(_table, id, {'quantity': newQty});
    }
  }

  Future<void> removeFromCart(int id) async {
    await _db.deleteRow(_table, id);
  }

  Future<void> clearCart() async {
    await _db.clearTable(_table);
  }
}
