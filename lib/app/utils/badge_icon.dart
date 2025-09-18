import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;

class BadgeIcon extends StatelessWidget {
  final IconData? icon;
  final String? imageAsset;
  final int? count;
  final double size;
  final Color iconColor;
  final Color backgroundColor;
  final Color badgeColor;
  final Color badgeTextColor;
  final VoidCallback? onPressed; // Added callback

  const BadgeIcon({
    super.key,
    this.icon,
    this.imageAsset,
    this.count,
    this.size = 40,
    this.iconColor = Colors.white,
    this.backgroundColor = Colors.black,
    this.badgeColor = Colors.red,
    this.badgeTextColor = Colors.white,
    this.onPressed, // Added
  });

  @override
  Widget build(BuildContext context) {
    final Widget content = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: imageAsset != null
            ? Image.asset(imageAsset!, width: size * 0.5, height: size * 0.5)
            : icon != null
                ? Icon(icon!, color: iconColor, size: size * 0.5)
                : const SizedBox(),
      ),
    );

    final Widget clickableContent = GestureDetector(
      onTap: onPressed,
      child: content,
    );

    if (count != null && count! > 0) {
      return badges.Badge(
        position: badges.BadgePosition.topEnd(top: 1, end: 2),
        badgeStyle: badges.BadgeStyle(
          badgeColor: badgeColor,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        ),
        badgeContent: Text(
          count! > 99 ? '99+' : count.toString(),
          style: TextStyle(
            color: badgeTextColor,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: clickableContent, // Use clickable content
      );
    } else {
      return clickableContent;
    }
  }
}
