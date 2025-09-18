import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/app/data/models/product_responce.dart';
import 'package:task/app/routes/routes.dart';
import 'package:task/app/utils/app_color.dart';
import 'package:task/app/utils/badge_icon.dart';
import 'package:task/app/widgets/app_network_image.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.isFav = false,
    this.onPressed,
  });
  final Product product;
  final bool? isFav;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed("${Routes.PRODUCT}/${product.id}");
      },
      child: Card(
        elevation: 6, // Slightly higher elevation for a floating effect
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16), // Softer corners
        ),
        shadowColor: Colors.black26, // Soft shadow color
        clipBehavior: Clip.antiAlias, // Ensures child respects border radius
        child: Stack(
          children: [
            Column(
              children: [
                // Product Image with smooth border clipping
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 4 / 3, // Adjust as per your design
                    child: Container(
                      decoration: BoxDecoration(color: AppColor.lightBlue),
                      child: Hero(
                        tag: "product_${product.id}",

                        child: AppNetworkImage(
                          imageUrl: product.thumbnail ?? '',
                        ),
                      ),
                    ),
                  ),
                ),
                // Title & Price Section
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          product.title ?? "N/A",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          product.price != null ? "\$${product.price}" : "N/A",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: 10,
              right: 10,
              child: isFav!
                  ? BadgeIcon(
                      onPressed: onPressed,
                      backgroundColor: Colors.transparent,

                      icon: Icons.close,
                      iconColor: AppColor.danger,
                    )
                  : Container(),
            ),
          ],
        ),
      ),
    );
  }
}
