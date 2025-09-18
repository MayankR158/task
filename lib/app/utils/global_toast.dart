import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:task/app/utils/app_spacing.dart';
import 'package:task/app/utils/app_style.dart';
import 'package:toastification/toastification.dart';

class GlobalToast {
  static void show({
    required String message,
    ToastificationType type = ToastificationType.info,
    ToastificationStyle style = ToastificationStyle.fillColored,
    AlignmentGeometry alignment = Alignment.topCenter,
    Duration duration = const Duration(seconds: 3),
  }) {
    toastification.show(
      type: type,
      style: style,
      alignment: alignment,
      autoCloseDuration: duration,
      showIcon: false,

      //Add smooth rounded corners and shadows
      primaryColor: _getTypeColor(type),
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 10,
          offset: const Offset(2, 4),
        ),
      ],
      //Add custom layout with icon + text
      title: Row(
        children: [
          Icon(_getTypeIcon(type), color: Colors.white, size: 22),
          const Gap(AppSpacing.xs),
          Expanded(
            child: Text(
              message,
              style: AppStyles.smallTitle.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  static void success(String message) {
    show(message: message, type: ToastificationType.success);
  }

  static void error(String message) {
    show(message: message, type: ToastificationType.error);
  }

  static void info(String message) {
    show(message: message, type: ToastificationType.info);
  }

  static void warning(String message) {
    show(message: message, type: ToastificationType.warning);
  }

  ///  Helper: Choose color based on type
  static Color _getTypeColor(ToastificationType type) {
    switch (type) {
      case ToastificationType.success:
        return Colors.green;
      case ToastificationType.error:
        return Colors.red;
      case ToastificationType.warning:
        return Colors.orange;
      case ToastificationType.info:
      default:
        return Colors.blue;
    }
  }

  /// Helper: Choose icon based on type
  static IconData _getTypeIcon(ToastificationType type) {
    switch (type) {
      case ToastificationType.success:
        return Icons.check_circle_rounded;
      case ToastificationType.error:
        return Icons.error_rounded;
      case ToastificationType.warning:
        return Icons.warning_amber_rounded;
      case ToastificationType.info:
      default:
        return Icons.info_rounded;
    }
  }
}
