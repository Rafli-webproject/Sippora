import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'product_service.dart';

class ProductState {
  final bool isLoading;
  final List<dynamic> products;
  final String? errorMessage;

  ProductState({this.isLoading = false, this.products = const [], this.errorMessage});
}

class ProductNotifier extends StateNotifier<ProductState> {
  final ProductService _service = ProductService();

  ProductNotifier() : super(ProductState(isLoading: true)) {
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    state = ProductState(isLoading: true);
    try {
      final data = await _service.getProducts();
      state = ProductState(isLoading: false, products: data);
    } catch (e) {
      state = ProductState(isLoading: false, errorMessage: e.toString());
    }
  }
}

final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((ref) => ProductNotifier());