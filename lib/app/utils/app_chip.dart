import 'package:flutter/material.dart';

import 'app_style.dart';

class AppChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const AppChip({
    super.key,
    required this.label,
    this.color = Colors.blue,
    this.textColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      side: BorderSide(color: textColor),
      label: Text(
        label,
        style: AppStyles.badge.copyWith(color: textColor),
      ),
      backgroundColor: color,
    );
  }
}
