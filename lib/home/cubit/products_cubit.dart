import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/model/product_model.dart';
import '../data/repo/products_repo.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepo _repo;

  ProductsCubit(this._repo) : super(ProductsInitial());

  Future<void> loadProducts() async {
    emit(ProductsLoading());
    try {
      final products = await _repo.getAllProducts();
      final categories = products.map((p) => p.category).toSet().toList()
        ..sort();

      emit(ProductsSuccess(
        allProducts: products,
        visibleProducts: products,
        categories: categories,
      ));
    } catch (e) {
      emit(ProductsFailure(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  void search(String query) {
    final current = state;
    if (current is! ProductsSuccess) return;
    _applyFilters(current, searchQuery: query);
  }

  void filterByCategory(String category) {
    final current = state;
    if (current is! ProductsSuccess) return;
    _applyFilters(current, selectedCategory: category);
  }

  void _applyFilters(ProductsSuccess current,
      {String? searchQuery, String? selectedCategory}) {
    final query = (searchQuery ?? current.searchQuery).toLowerCase();
    final category = selectedCategory ?? current.selectedCategory;

    var filtered = current.allProducts.where((p) {
      final matchesCategory = category.isEmpty || p.category == category;
      final matchesQuery =
          query.isEmpty || p.title.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();

    emit(current.copyWith(
      visibleProducts: filtered,
      searchQuery: query,
      selectedCategory: category,
    ));
  }
}
