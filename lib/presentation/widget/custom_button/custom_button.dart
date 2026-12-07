import 'package:bazaarly_app/core/theme/app_radius.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onTap,
    required this.name,
    required this.buttBackgroundColor,
    required this.titleColor,
  });
  final VoidCallback onTap;
  final String name;
  final Color titleColor;
  final Color buttBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Container(
          height: 52,
          width: 354,
          decoration: BoxDecoration(
            color: buttBackgroundColor,
            borderRadius: AppRadius.radius99,
            border: Border.all(width: 1, color: AppColors.borderColor),
          ),
          child: Center(
            child: Text(
              name,
              style: TextStyle(
                color: titleColor,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
