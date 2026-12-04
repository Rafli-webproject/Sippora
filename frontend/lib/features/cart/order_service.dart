import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/api/api_client.dart';

class OrderService {
  final Dio _dio = ApiClient().dio;

  Future<bool> createOrder({
    required String shippingAddress,
    required String paymentMethod,
    required List<Map<String, dynamic>> items,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      final response = await _dio.post(
        '/orders',
        data: {
          'shippingAddress': shippingAddress,
          'paymentMethod': paymentMethod,
          'items': items,
        },
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );
      
      return response.statusCode == 201;
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? 'Gagal membuat pesanan';
    }
  }
}