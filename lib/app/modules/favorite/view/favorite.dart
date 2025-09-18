import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/app/modules/favorite/controller/favorite_controller.dart';
import 'package:task/app/utils/app_color.dart';

import '../../../utils/app_bar.dart';
import '../../../utils/app_spacing.dart';
import '../../product/view/widget/product_grid_view.dart';

class Favorite extends GetView<FavoriteController> {
  const Favorite({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        foregroundColor: AppColor.darkText,
        title: 'Favorites',
      ),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return const Center(child: Text('No products found'));
        }

        return Container(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: ProductGridView(
            onProductPressed: (product) {
              controller.removeFavorite(product.id!);
            },
            products: controller.favorites,
            isFav: true,
          ),
        );
      }),
    );
  }
}
