import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/app/modules/favorite/controller/favorite_controller.dart';
import 'package:task/app/modules/product/controller/product_controller.dart';
import 'package:task/app/widgets/list_selector.dart';
import '../../../data/models/product_responce.dart';

class HomeController extends GetxController {
  final scrollController = ScrollController();
  final searchController = TextEditingController();
  final ProductController _productController = Get.find();
  final FavoriteController _favoriteController = Get.find();

  List<Product> get filteredProducts => _productController.filteredProducts;

  RxBool get isLoading => _productController.isInitialLoading;
  RxBool get isProductLoading => _productController.isPaginating;

  RxInt get totalFavorites => _favoriteController.favorites.length.obs;
  List<Product> get _products => _productController.products;
  final RxString _selCate = 'All'.obs;
  @override
  void onInit() {
    super.onInit();
    // filteredProducts.assignAll(_products);
    searchController.addListener(_onSearchChanged);
    scrollController.addListener(_onScroll);
  }

  void _onSearchChanged() {
    _productController.search(searchController.text);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200 &&
        !_productController.isPaginating.value && // prevent duplicate calls
        _productController.hasMore.value && // only call if more data
        searchController.text.isEmpty &&
        _selCate.value == "All") {
      log("Load Called");
      _productController.fetchProducts();
    }
  }

  Future<void> refreshProducts() async {
    log("Refreshed Called");
    await _productController.fetchProducts(isRefresh: true);
  }

  void openCategorySelector() {
    Get.bottomSheet(
      SizedBox(
        height: Get.height * 0.5,

        child: ListSelector(
          title: "Select Category",
          subtitle: "Pick one category for products",
          items: (["All"] + _products.map((p) => p.category!).toSet().toList())
              .obs,
          selectedItem: _selCate,

          onSelected: (cat) => _selectCategory(cat),
        ),
      ),

      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
    );
  }

  void _selectCategory(String cat) async {
    _selCate.value = cat;
    if (_selCate.value == "All") {      refreshProducts();

    } else {
      await _productController.fetchProductsByCategory(cat);
    }
    Get.back(); // close bottom sheet
  }

  @override
  void onClose() {
    searchController.removeListener(_onSearchChanged);
    scrollController.removeListener(_onScroll);
    searchController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
