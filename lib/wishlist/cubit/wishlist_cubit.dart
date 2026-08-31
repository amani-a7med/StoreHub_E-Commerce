import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/model/wishlist_model.dart';
import '../data/repo/wishlist_repo_db.dart';

part 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final WishlistRepoDb _repo;

  WishlistCubit(this._repo) : super(WishlistInitial());

  Future<void> loadWishlist() async {
    emit(WishlistLoading());
    await _refresh();
  }

  bool isInWishlist(int id) {
    final s = state;
    if (s is WishlistLoaded) {
      return s.items.any((e) => e.id == id);
    }
    return false;
  }

  /// Toggles wishlist state for a product - used by the heart icon
  /// on product cards and the product details screen.
  Future<void> toggleWishlist({
    required int id,
    required String title,
    required double price,
    required String thumbnail,
  }) async {
    try {
      if (isInWishlist(id)) {
        await _repo.removeFromWishlist(id);
      } else {
        await _repo.addToWishlist(
            id: id, title: title, price: price, thumbnail: thumbnail);
      }
      await _refresh();
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }

  Future<void> _refresh() async {
    try {
      final items = await _repo.getWishlistItems();
      emit(WishlistLoaded(items));
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }
}
