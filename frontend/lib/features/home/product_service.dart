import 'package:dio/dio.dart';
import '../../core/api/api_client.dart';

class ProductService {
  final Dio _dio = ApiClient().dio;

  Future<List<dynamic>> getProducts() async {
    try {
      final response = await _dio.get('/products');
      return response.data['data'];
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? 'Gagal mengambil data produk';
    }
  }
}