import 'package:bazaarly_app/presentation/screen/authentication/forget_password/forget_password.dart';
import 'package:bazaarly_app/presentation/screen/authentication/login_screen/login_screen.dart';
import 'package:bazaarly_app/presentation/widget/custom_button/custom_button.dart';
import 'package:bazaarly_app/presentation/widget/custom_textFormField/custom_text_form_field.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CheckYourInboxScreen extends StatelessWidget {
  const CheckYourInboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: AppColors.appBackgroundColor,
      //   title: Text(
      //     StaticString.login,
      //     style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
      //   ),
      // ),
      backgroundColor: AppColors.appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///===================> Arrow Loin Icon Button <=======================
             SizedBox(height: 20),
            Row(
              spacing: 10,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.popUntil(context, (route) => route.isFirst,);

                  },
                  child: Icon(Icons.arrow_back_outlined),
                ),

                Text(
                  StaticString.login,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ],
            ),

            ///===================> Inbox Icon <=======================
            SizedBox(height: 71),
            Container(
              height: 62,
              width: 62,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Color(0xffDDCDBD),
                borderRadius: BorderRadius.circular(99),
              ),
              child: SvgPicture.asset(
                "assets/inbox_icon/inbox_icon.svg",
                width: 40,
                height: 40,
              ),
            ),

            ///===================> Reset your password Text <=======================
            SizedBox(height: 40),
            Text(
              StaticString.checkYourInbox,
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w700),
            ),
            Text(
              StaticString.ifYouHaveAnAccountWith,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),

            ///========================> Log In Button <==========================
            SizedBox(height: 300),
            CustomButton(
              onTap: () {
                 Navigator.popUntil(context, (route) => route.isFirst,);
              },
              name: StaticString.backToLogIn,
              titleColor: AppColors.paperColor,
              buttBackgroundColor: AppColors.buttonBackgroundColor,
            ),
            ///========================> Try Another Email Button <==========================
            SizedBox(height: 24),
            GestureDetector(onTap: () {
              Navigator.pop(context);

            }, child: Center(child: Text(StaticString.tryAnotherEmail, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),)))
            
          ],
        ),
      ),
    );
  }
}
