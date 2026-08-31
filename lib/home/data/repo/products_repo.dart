import '../../../core/network/api_client.dart';
import '../model/product_model.dart';

class ProductsRepo {
  final ApiClient _client = ApiClient.instance;

  Future<List<ProductModel>> getAllProducts() async {
    final data = await _client.get('/products', queryParameters: {
      'limit': 100,
    });
    final list = (data['products'] as List)
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }

  Future<List<ProductModel>> getProductsByCategory(String category) async {
    final data = await _client.get('/products/category/$category');
    final list = (data['products'] as List)
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return list;
  }
}
