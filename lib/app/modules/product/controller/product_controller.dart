import 'dart:developer';
import 'package:get/get.dart';
import 'package:task/app/utils/global_toast.dart';

import '../../../data/models/product_responce.dart';
import '../../../data/services/api_service.dart';
import '../../../utils/general_function.dart';
import '../../favorite/controller/favorite_controller.dart';

class ProductController extends GetxController {
  final ApiService _apiService = Get.find();
  final FavoriteController _favoriteController = Get.find();

  final RxList<Product> _products = <Product>[].obs;
  RxList<Product> get products => _products;

  final RxString _searchQuery = ''.obs;
  List<Product> get filteredProducts {
    if (_searchQuery.value.isEmpty) return _products;
    return _products
        .where(
          (p) =>
              p.title?.toLowerCase().contains(
                _searchQuery.value.toLowerCase(),
              ) ??
              false,
        )
        .toList();
  }

  final Rx<Product> _productDetail = Product().obs;
  Rx<Product> get productDetail => _productDetail;

  final RxBool _isInitialLoading = false.obs;
  RxBool get isInitialLoading => _isInitialLoading;

  final RxBool _isPaginating = false.obs;
  RxBool get isPaginating => _isPaginating;

  final RxBool _isLoadingDetail = false.obs;
  RxBool get isLoadingDetail => _isLoadingDetail;

  var hasMore = true.obs;
  int _skip = 0;
  final int _limit = getPageLimit();

  void search(String query) {
    _searchQuery.value = query;
  }

  @override
  void onInit() {
    super.onInit();
    fetchProducts(isRefresh: true);
  }

  Future<void> fetchProducts({bool isRefresh = false}) async {
    if (isRefresh) {
      _skip = 0;
      hasMore.value = true;
      _products.clear();
      _isInitialLoading.value = true;
    } else {
      if (_isPaginating.value || !hasMore.value) return;
      _isPaginating.value = true;
    }

    try {
      final response = await _apiService.getProducts(
        skip: _skip,
        limit: _limit,
      );

      if (response.products == null || response.products!.isEmpty) {
        hasMore.value = false;
      } else {
        _products.addAll(response.products!);
        _skip += _limit;
      }
    } catch (e) {
      log("Error: $e");
      GlobalToast.error(e.toString());
    } finally {
      if (isRefresh) {
        _isInitialLoading.value = false;
      } else {
        _isPaginating.value = false;
      }
    }
  }

  Future<void> fetchProductsByCategory(String cateId) async {
    _isPaginating.value = true;
    _products.clear();
    try {
      final response = await _apiService.getProductsByCategory(cateId);
      if (response.products != null && response.products!.isNotEmpty) {
        _products.addAll(response.products!);
      }
    } catch (e) {
      log("Error: $e");
      GlobalToast.error(e.toString());
    } finally {
      _isPaginating.value = false;
    }
  }

  Future<void> fetchProductDetail(int id) async {
    _isLoadingDetail.value = true;
    try {
      _productDetail.value = Product();
      var res = await _apiService.getProductDetail(id);
      _productDetail.value = res;
    } catch (e) {
      log("Error: $e");
      GlobalToast.error(e.toString());
    } finally {
      _isLoadingDetail.value = false;
    }
  }

  void addFav() {
    _favoriteController.addFavorite(_productDetail.value);
  }
}
