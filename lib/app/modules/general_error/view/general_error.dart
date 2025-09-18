import 'package:flutter/material.dart';
import 'package:gap/gap.dart' show Gap;
import 'package:get/get.dart';
import 'package:task/app/utils/app_spacing.dart';

class GeneralError extends StatelessWidget {
  const GeneralError({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final status = args['status']?.toString() ?? "Error";
    final message = args['message']?.toString() ?? "Something went wrong";

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 80,
                color: Colors.redAccent,
              ),
              const Gap(AppSpacing.mds),
              Text(
                "Error $status",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(AppSpacing.md),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const Gap(AppSpacing.lg),
              ElevatedButton(
                onPressed: () => Get.until((route) => route.isFirst),
                child: const Text("Go Home"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
