import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

import 'package:task/app/data/models/product_responce.dart';
import 'package:task/app/routes/routes.dart'; 

class ApiService extends GetxService {
  late final Dio _dio;

  static const String _baseUrl = 'https://dummyjson.com/';

  @override
  void onInit() {
    super.onInit();
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 8), // shorter timeout
        receiveTimeout: const Duration(seconds: 8),
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  // 📦 Error handler
  Never _handleDioError(DioException e, StackTrace st, String context) {
    final status = e.response?.statusCode;
    final message = e.response?.data?['message'] ?? e.message;

    log('❌ [$context] DioError ($status): $message\n$st');

    // ✅ Handle slow internet
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      Get.offNamed(Routes.SLOW_INTERNET);
      throw Exception("Slow internet. Redirected to error screen.");
    }

    // ✅ Handle server / not found errors
    if (status != null && (status == 404 || status >= 500)) {
      Get.offAllNamed(Routes.GENERAL_ERROR, arguments: {
        "status": status,
        "message": message,
      });
      throw Exception("Server error ($status). Redirected to error screen.");
    }

    // Default error
    Get.offAllNamed(Routes.GENERAL_ERROR, arguments: {
      "status": status,
      "message": message,
    });

    throw Exception('$context failed: $message');
  }

  // 🛍 Get all products
  Future<ProductListResponse> getProducts({
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final res = await _dio.get(
        '/products',
        queryParameters: {"skip": skip, "limit": limit},
      );
      return ProductListResponse.fromJson(res.data);
    } on DioException catch (e, st) {
      _handleDioError(e, st, 'Get Products');
    }
  }

  // 🛍 Get single product detail
  Future<Product> getProductDetail(int id) async {
    try {
      final res = await _dio.get('/products/$id');
      return Product.fromJson(res.data);
    } on DioException catch (e, st) {
      _handleDioError(e, st, 'Get Product Detail');
    }
  }

  Future<ProductListResponse> getProductsByCategory(String cateId) async {
    try {
      final res = await _dio.get("/products/category/$cateId");
      return ProductListResponse.fromJson(res.data);
    } on DioException catch (e) {
      throw Exception("Failed to fetch products: ${e.message}");
    }
  }
}
