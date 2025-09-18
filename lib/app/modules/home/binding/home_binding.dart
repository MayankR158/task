import 'package:get/get.dart';
import 'package:task/app/modules/product/controller/product_controller.dart';

import '../../favorite/controller/favorite_controller.dart';
import '../controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<FavoriteController>(() => FavoriteController());

    Get.lazyPut<ProductController>(() => ProductController());
  }
}
