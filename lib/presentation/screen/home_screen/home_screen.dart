import 'package:bazaarly_app/core/theme/app_radius.dart';
import 'package:bazaarly_app/presentation/widget/custom_app_bar/custom_app_bar.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Custom App Bar
            const SizedBox(height: 20),

            CustomAppBar(
              showProfile: true,
            ),

            const SizedBox(height: 20),

            // Hero Section
            SizedBox(
              width: 354,
              height: 170,
              child: Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: SvgPicture.asset(
                  "assets/image/marketplace_hero.svg",
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}