import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task/app/data/models/product_responce.dart';
import '../../../utils/global_toast.dart';

class FavoriteController extends GetxController {
  static const _storageKey = 'user_favorites';

  // Reactive list to store user's favorite products
  final RxList<Product> _userFav = <Product>[].obs;

  // Expose favorites as read-only
  RxList<Product> get favorites => _userFav;

  @override
  void onInit() {
    super.onInit();
    _loadFavorites(); // Load favorites from storage when controller starts
  }

  // Load favorites from SharedPreferences
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favString = prefs.getString(_storageKey);

    if (favString != null && favString.isNotEmpty) {
      try {
        final List<dynamic> jsonList = jsonDecode(favString);
        _userFav.assignAll(jsonList.map((e) => Product.fromJson(e)).toList());
      } catch (e) {
        GlobalToast.error("Failed to load favorites");
      }
    }
  }

  // Save current favorites to SharedPreferences
  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(
      _userFav.map((p) => p.toJson()).toList(),
    );
    await prefs.setString(_storageKey, jsonString);
  }

  // Add product to favorites
  Future<void> addFavorite(Product product) async {
    if (!_userFav.any((p) => p.id == product.id)) {
      _userFav.add(product);
      GlobalToast.success("Product added to favorites");
      await _saveFavorites();
    } else {
      GlobalToast.warning("Product already in favorites");
    }
  }

  // Remove product from favorites
  Future<void> removeFavorite(int productId) async {
    final exists = _userFav.any((p) => p.id == productId);
    if (exists) {
      _userFav.removeWhere((p) => p.id == productId);
      await _saveFavorites();
    }
  }

  // Toggle favorite status
  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product.id!)) {
      await removeFavorite(product.id!);
      GlobalToast.info("Removed from favorites");
    } else {
      await addFavorite(product);
    }
  }

  // Check if product is in favorites
  bool isFavorite(int productId) {
    return _userFav.any((p) => p.id == productId);
  }
}
