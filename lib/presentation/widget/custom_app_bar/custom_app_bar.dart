import 'package:bazaarly_app/core/theme/app_radius.dart';
import 'package:bazaarly_app/presentation/screen/profile_screen/profile_screen/profile_screen.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    this.showProfile = false,
    //this.showBanner = false,
  });
  final bool showProfile;
  //final bool showBanner;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        ///============================> Bazaarly Banner and Text <======================
        // if (showBanner)
        Row(
          spacing: 10,
          children: [
            Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: AppColors.forestColor,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Center(
                child: Text(
                  "B",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Text(
              StaticString.bazaarly,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
          ],
        ),

        ///======================> Profile Icon Button <==========================
        if (showProfile)
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen()),
              );
            },
            child: Row(
              children: [
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: AppColors.colorOat,
                    borderRadius: AppRadius.radius99,
                  ),
                  child: Center(
                    child: Text(
                      "J",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
