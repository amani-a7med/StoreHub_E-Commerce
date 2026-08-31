import '../../../core/database/database_helper.dart';
import '../model/wishlist_model.dart';

/// Wishlist persistence, fully offline via Sqflite - same pattern as CartRepoDb.
class WishlistRepoDb {
  final _db = DatabaseHelper.instance;
  static const _table = DatabaseHelper.wishlistTable;

  Future<List<WishlistItemModel>> getWishlistItems() async {
    final rows = await _db.getAllRows(_table);
    return rows.map((r) => WishlistItemModel.fromMap(r)).toList();
  }

  Future<bool> isInWishlist(int id) async {
    final row = await _db.getRowById(_table, id);
    return row != null;
  }

  Future<void> addToWishlist({
    required int id,
    required String title,
    required double price,
    required String thumbnail,
  }) async {
    await _db.insertRow(_table, {
      'id': id,
      'title': title,
      'price': price,
      'thumbnail': thumbnail,
    });
  }

  Future<void> removeFromWishlist(int id) async {
    await _db.deleteRow(_table, id);
  }
}
