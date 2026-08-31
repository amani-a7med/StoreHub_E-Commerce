part of 'products_cubit.dart';

abstract class ProductsState extends Equatable {
  const ProductsState();
  @override
  List<Object?> get props => [];
}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<ProductModel> allProducts;
  final List<ProductModel> visibleProducts;
  final List<String> categories;
  final String selectedCategory;
  final String searchQuery;

  const ProductsSuccess({
    required this.allProducts,
    required this.visibleProducts,
    required this.categories,
    this.selectedCategory = '',
    this.searchQuery = '',
  });

  ProductsSuccess copyWith({
    List<ProductModel>? visibleProducts,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return ProductsSuccess(
      allProducts: allProducts,
      visibleProducts: visibleProducts ?? this.visibleProducts,
      categories: categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props =>
      [allProducts, visibleProducts, categories, selectedCategory, searchQuery];
}

class ProductsFailure extends ProductsState {
  final String message;
  const ProductsFailure(this.message);
  @override
  List<Object?> get props => [message];
}
