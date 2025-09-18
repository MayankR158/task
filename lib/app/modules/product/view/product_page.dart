import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:task/app/modules/product/controller/product_controller.dart';
import 'package:task/app/utils/app_color.dart';
import 'package:task/app/utils/app_loading.dart';
import 'package:task/app/utils/app_spacing.dart';
import 'package:task/app/widgets/action_button.dart';
import 'package:task/app/widgets/app_network_image.dart';

import '../../../utils/app_chip.dart';
import '../../../utils/app_style.dart';

class ProductPage extends GetView<ProductController> {
  ProductPage({super.key});
  final String id = Get.parameters['id'] ?? '';

  @override
  Widget build(BuildContext context) {
    controller.fetchProductDetail(int.parse(id));
    return Obx(() {
      if (controller.isLoadingDetail.value) {
        return const AppLoading();
      }

      var product = controller.productDetail.value;

      return Scaffold(
        extendBody: false,
        body: CustomScrollView(
          slivers: [
            // Image AppBar
            SliverAppBar(
              pinned: true,
              expandedHeight: 400,
              foregroundColor: AppColor.primaryColor,
              backgroundColor: Colors.white,

              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(color: AppColor.lightBlue),
                  child: Hero(
                    tag: "product_${product.id}",

                    child: AppNetworkImage(
                      imageUrl: product.thumbnail ?? '',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),

            // Product Details
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title & Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.title ?? "N/A",
                            style: AppStyles.largeTitle,
                          ),
                        ),
                        Text("\$${product.price}", style: AppStyles.bigPrice),
                      ],
                    ),
                    const Gap(AppSpacing.sm),

                    // Category + Brand
                    Wrap(
                      spacing: 8,
                      children: [
                        if (product.category != null)
                          AppChip(
                            label: product.category!,
                            color: Colors.blue.shade50,
                            textColor: Colors.blue.shade300,
                          ),
                        if (product.brand != null)
                          AppChip(
                            label: product.brand!,
                            color: Colors.green.shade50,
                            textColor: Colors.green.shade300,
                          ),
                      ],
                    ),

                    const Gap(AppSpacing.sm),

                    // Description
                    Text("Description", style: AppStyles.headline),
                    const Gap(AppSpacing.xs),
                    Text(product.description ?? "N/A", style: AppStyles.desc),
                    const Gap(AppSpacing.sm),

                    // Stock & Warranty
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Stock: ${product.stock}",
                          style: AppStyles.mediumText.copyWith(),
                        ),
                        if (product.availabilityStatus != null)
                          AppChip(
                            label: product.availabilityStatus!,
                            color: Colors.green.shade50,
                            textColor: Colors.green.shade300,
                          )
                        else
                          Container(),
                      ],
                    ),
                    if (product.warrantyInformation != null)
                      Text(
                        "Warranty: ${product.warrantyInformation}",
                        style: AppStyles.smallText,
                      ),
                    if (product.shippingInformation != null)
                      Text(
                        "Shipping: ${product.shippingInformation}",
                        style: AppStyles.smallText,
                      ),
                    if (product.returnPolicy != null)
                      Text(
                        "Return Policy: ${product.returnPolicy}",
                        style: AppStyles.smallText,
                      ),
                    const Gap(AppSpacing.sm),

                    // Dimensions
                    if (product.dimensions != null) ...[
                      Text("Dimensions", style: AppStyles.headline),
                      const Gap(AppSpacing.xs),
                      Text(
                        "W: ${product.dimensions?.width} | H: ${product.dimensions?.height} | D: ${product.dimensions?.depth}",
                        style: AppStyles.smallText,
                      ),
                    ],
                    const Gap(AppSpacing.sm),

                    // Reviews
                    if (product.reviews != null &&
                        product.reviews!.isNotEmpty) ...[
                      Text("Reviews", style: AppStyles.headline),
                      const Gap(AppSpacing.xs),

                      ListView.builder(
                        itemCount: product.reviews?.length ?? 0,
                        shrinkWrap: true,
                        padding: EdgeInsets.all(0),
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          var review = product.reviews![index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    review.reviewerName ?? "Anonymous",
                                    style: AppStyles.mediumText,
                                  ),
                                  const Gap(AppSpacing.sm),
                                  Text(
                                    review.comment ?? "",
                                    style: AppStyles.smallText,
                                  ),
                                  const Gap(AppSpacing.sm),
                                  Text(
                                    "⭐ ${review.rating}",
                                    style: AppStyles.price,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      // const  Gap(AppSpacing.massive)
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.xs,
              horizontal: AppSpacing.lg,
            ),
            child: ActionButton(
              textColor: AppColor.lightText,

              backgroundColor: AppColor.deepOrangeShade,
              onPressed: () {
                controller.addFav();
              },
              text: "Add to Favorite",
            ),
          ),
        ),
      );
    });
  }
}
