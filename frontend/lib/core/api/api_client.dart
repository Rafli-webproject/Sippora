import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;
  
  // Gunakan 10.0.2.2 untuk Emulator Android, atau localhost untuk Web
  static const String baseUrl = 'http://10.0.2.2:5000/api'; 

  ApiClient() : dio = Dio(BaseOptions(baseUrl: baseUrl)) {
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Nanti token JWT disisipkan di sini
        return handler.next(options);
      },
    ));
  }
}
