import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../utils/app_style.dart';

class ActionButton extends StatelessWidget {

  const ActionButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isDefaltIconColor = false,
    this.icon,
    this.imageAsset,
    this.backgroundColor = Colors.white,
    this.gradient,
    this.iconColor,
    this.textColor = Colors.black,
    this.enableShadow = false,
  });
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final String? imageAsset;
  final bool? isDefaltIconColor;
  final Color backgroundColor;
  final Gradient? gradient;
  final Color? iconColor;
  final Color textColor;
  final bool enableShadow;

  Widget _buildLeading(Color effectiveIconColor) {
    if (imageAsset != null) {
      return Image.asset(
        imageAsset!,
        width: 24,
        height: 24,
        color: isDefaltIconColor! ? null : effectiveIconColor,
      );
    } else if (icon != null) {
      return Icon(icon!, color: effectiveIconColor, size: 24);
    } else {
      return const SizedBox(width: 24);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null;

    final Color effectiveTextColor = isDisabled
        ? Colors.grey.shade300
        : textColor;

    final Color effectiveIconColor = isDisabled
        ? Colors.grey.shade300
        : (iconColor ?? textColor);

    final Color effectiveBackgroundColor = isDisabled
        ? Colors.grey.shade500
        : backgroundColor;

    final Gradient? effectiveGradient = isDisabled ? null : gradient;

    return GestureDetector(
      onTap: isDisabled || isLoading ? null : onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: effectiveGradient == null ? effectiveBackgroundColor : null,
          gradient: effectiveGradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: enableShadow && !isDisabled
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            _buildLeading(effectiveIconColor),
            const Gap(20),
            Expanded(
              child: isLoading
                  ? Center(
                      child: CircularProgressIndicator.adaptive(
                      
                      ),
                    )
                  : Text(
                      text,
                      textAlign: TextAlign.center,
                      style: AppStyles.boldText.copyWith(
                        color: effectiveTextColor,
                        fontSize: 15,
                      ),
                    ),
            ),
            const Gap(45),
          ],
        ),
      ),
    );
  }
}
