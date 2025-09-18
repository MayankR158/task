import 'package:flutter/material.dart';

import 'app_color.dart';
import 'app_style.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? leadWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? foregroundColor;

  final Color? titleColor;
  final bool centerTitle;
  final bool glassOnScroll;
  final ScrollController? scrollController;

  const CustomAppBar({
    super.key,
    this.title,
    this.leadWidget,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.foregroundColor,
    this.centerTitle = false,
    this.titleColor,
    this.glassOnScroll = false,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColor.bgcolor,
      elevation: 0,
      foregroundColor: foregroundColor,
      scrolledUnderElevation: 0,
      centerTitle: centerTitle,
      leading: leading,
      title: leadWidget ??
          (title != null
              ? Text(
                  title!,
                  style: AppStyles.mediumTitle.copyWith(
                    color: foregroundColor ?? titleColor ?? AppColor.darkText,
                  ),
                )
              : null),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
