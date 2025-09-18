import 'package:get/get.dart';
import 'package:task/app/modules/product/controller/product_controller.dart';

import '../../favorite/controller/favorite_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoriteController>(() => FavoriteController());

    Get.lazyPut<ProductController>(() => ProductController());
  }
}
