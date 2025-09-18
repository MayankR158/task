import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:task/app/utils/app_color.dart';
import 'package:task/app/utils/app_spacing.dart';

class SlowInternet extends StatelessWidget {
  const SlowInternet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 80, color: AppColor.danger),
            const Gap(AppSpacing.md),
            const Text("Your internet seems too slow."),
            ElevatedButton(
              onPressed: () => Get.until((route) => route.isFirst),
              child: const Text("Back to home"),
            ),
          ],
        ),
      ),
    );
  }
}
