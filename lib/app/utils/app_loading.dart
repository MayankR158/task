import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:task/app/utils/app_color.dart';

class AppLoading extends StatelessWidget {
  final Color color;
  final double size;
  final String? text;

  const AppLoading({
    super.key,
    this.color = Colors.blue,
    this.size = 50,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: AppColor.bgcolor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoadingAnimationWidget.staggeredDotsWave(color: color, size: size),
            if (text != null) ...[
              const SizedBox(height: 12),
              Text(
                text!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
