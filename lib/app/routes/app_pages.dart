import 'package:get/get.dart';
import 'package:task/app/modules/favorite/binding/favorite_binding.dart';
import 'package:task/app/modules/favorite/view/favorite.dart';
import 'package:task/app/modules/product/binding/product_binding.dart'
    show ProductBinding;
import 'package:task/app/modules/product/view/product_page.dart';
import '../modules/general_error/view/general_error.dart';
import '../modules/home/binding/home_binding.dart';
import '../modules/home/view/home.dart';
import '../modules/slow_internet/view/slow_internet.dart';
import 'routes.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(name: Routes.HOME, page: () => Home(), binding: HomeBinding()),
    GetPage(
      name: "${Routes.PRODUCT}/:id",
      page: () => ProductPage(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: Routes.FAVORITE,
      page: () => Favorite(),
      binding: FavoriteBinding(),
    ),
    GetPage(name: Routes.SLOW_INTERNET, page: () => SlowInternet()),
        GetPage(name: Routes.GENERAL_ERROR, page: () => GeneralError()),

  ];
}
