import 'package:dio/dio.dart';

class Api {
  final Dio _dio = Dio();

  Future<dynamic> get(String url) async {
    try {
      Response response = await _dio.get(url);
      return response.data;
    } catch (e) {
      throw Exception("Failed to load data: $e");
    }
  }

  Future<dynamic> post({
    required String url,
    required dynamic body,
    required String? token,
  }) async {
    try {
      Options options = Options(
        headers: token != null ? {"Authorization": "Bearer $token"} : null,
      );

      Response response = await _dio.post(url, data: body, options: options);

      return response.data;
    } catch (e) {
      throw Exception("Failed to load data: $e");
    }
  }

  Future<dynamic> put({
    required String url,
    required dynamic body,
    required String? token,
  }) async {
    try {
      Options options = Options(
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      Response response = await _dio.put(url, data: body, options: options);

      return response.data;
    } catch (e) {
      throw Exception("Failed to load data: $e");
    }
  }
}
