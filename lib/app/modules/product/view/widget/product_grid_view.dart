import 'package:flutter/material.dart';
import 'package:task/app/data/models/product_responce.dart';
import '../../../../utils/general_function.dart';
import '../shimmer/product_card_shimmer.dart';
import 'product_card.dart';

class ProductGridView extends StatelessWidget {
  final List<Product> products;
  final ScrollController? scrollController;
  final bool? isFav;
  final bool? isLoading;
  final Function(Product product)? onProductPressed;

  const ProductGridView({
    super.key,
    required this.products,
    this.scrollController,
    this.isFav = false,
    this.onProductPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      controller: scrollController,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: getGridCount(),
        childAspectRatio: 0.7,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount:
          products.length +
          (isLoading! ? getPageLimit() : 0), // add shimmer count
      itemBuilder: (context, index) {
        if (index < products.length) {
          final product = products[index];
          return ProductCard(
            product: product,
            isFav: isFav,
            onPressed: () {
              if (onProductPressed != null) {
                onProductPressed!(product);
              }
            },
          );
        } else {
          // Show shimmer placeholders for next 10 items
          return const ProductCardShimmer();
        }
      },
    );
  }
}
