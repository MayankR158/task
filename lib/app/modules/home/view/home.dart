import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/app/routes/routes.dart';
import 'package:task/app/utils/app_bar.dart';
import 'package:task/app/utils/app_color.dart' show AppColor;
import 'package:task/app/utils/app_spacing.dart';
import '../../../utils/app_loading.dart';
import '../../../utils/badge_icon.dart';
import '../../../widgets/app_textfield.dart';
import '../../product/view/widget/product_grid_view.dart';
import '../controller/home_controller.dart';
import 'package:gap/gap.dart';

class Home extends GetView<HomeController> {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const AppLoading();
      }
      return Scaffold(
        appBar: CustomAppBar(
          title: 'Products',
          actions: [
            BadgeIcon(
              imageAsset: 'assets/icons/love.png',
              backgroundColor: Colors.transparent,
              iconColor: AppColor.primaryColor,
              count: controller.totalFavorites.value,
              onPressed: () => Get.toNamed(Routes.FAVORITE),
              size: 50,
            ),

            Gap(AppSpacing.sm),
          ],
        ),
        body: RefreshIndicator.adaptive(
          onRefresh: () => controller.refreshProducts(),

          child: Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: controller.searchController,

                        prefixIcon: Icon(Icons.search),
                        hintText: "Search",
                      ),
                    ),
                    BadgeIcon(
                      backgroundColor: Colors.transparent,
                      iconColor: AppColor.primaryColor,
                      icon: Icons.more_vert, 
                      size: 55,
                      onPressed: () {
                        controller.openCategorySelector();
                      },
                    ),
                  ],
                ),
                Gap(AppSpacing.sm),
                Expanded(
                  child: controller.filteredProducts.isEmpty && !controller.isProductLoading.value
                      ? const Center(child: Text('No products found'))
                      : ProductGridView(
                          isLoading: controller.isProductLoading.value,
                          products: controller.filteredProducts,
                          scrollController: controller.scrollController,
                        ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
