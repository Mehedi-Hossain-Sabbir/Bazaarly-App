 import 'package:bazaarly_app/presentation/screen/authentication/change_password/change_password.dart';
import 'package:bazaarly_app/presentation/screen/authentication/login_screen/login_screen.dart';
import 'package:bazaarly_app/presentation/screen/profile_screen/custom_profile_menu_card/custom_profile_menu_card.dart';
import 'package:bazaarly_app/presentation/widget/custom_button/custom_button.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///==========================> Bazaarly Logo and Text <=========================
            SizedBox(height: 20),
            Row(
              spacing: 10,
              children: [
                Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: AppColors.buttonBackgroundColor,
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

            ///==========================> Your Account Text <=========================
            SizedBox(height: 35),
            Text(
              StaticString.yourAccount,
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w700),
            ),

            ///=============================>   <==========================
            SizedBox(
              width: 354,
              height: 155,
              child: Card(
                color: AppColors.colorOat,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,

                    children: [
                      Text(
                        "j",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "Jahid Hasan",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "jahid@example.com",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            ///========================> Edit Name <======================
            SizedBox(height: 15),
            CustomProfileMenuCard(
              title: StaticString.editName,
              subTitle: StaticString.updateTheNameOnYour,
              onTab: () {},
            ),

            ///========================> Change Password <======================
            SizedBox(height: 12),
            CustomProfileMenuCard(
              title: StaticString.changePassword,
              subTitle: StaticString.updateYourSignIn,
              onTab: () {
                Navigator.push(context,MaterialPageRoute(builder: (context) => ChangePassword(),));
              },
            ),

            ///========================> SellOn Bazaarly <======================
            SizedBox(height: 12),
            CustomProfileMenuCard(
              title: StaticString.sellOnBazaarly,
              subTitle: StaticString.createAndManage,
              onTab: () {},
            ),

            ///======================> Log Out Button <====================
            SizedBox(height: 107),
            CustomButton(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context) => LoginScreen(),));

              },
              name: StaticString.logOut,
              titleColor:AppColors.blackColor ,
              buttBackgroundColor: AppColors.appBackgroundColor,
            ),
          ],
        ),
      ),
    );
  }
}
