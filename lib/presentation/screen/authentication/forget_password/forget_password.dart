import 'package:bazaarly_app/presentation/screen/authentication/forget_password/check_your_inbox_screen.dart';
import 'package:bazaarly_app/presentation/widget/custom_button/custom_button.dart';
import 'package:bazaarly_app/presentation/widget/custom_textFormField/custom_text_form_field.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appBackgroundColor,
        title: Text(
          StaticString.login,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      backgroundColor: AppColors.appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///===================> Reset your password Text <=======================
            SizedBox(height: 40),
            Text(
              StaticString.resetYour,
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w700),
            ),
            Text(
              StaticString.enterYourEmailAnd,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),

            ///=================> Email Address Text Form Field <===================
            SizedBox(height: 62),
            Text(
              StaticString.emailAddress,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            SizedBox(height: 6),
            CustomTextFormField(
              hintText: "you@example.com",
              textEditingController: TextEditingController(),
            ),

            ///========================> Log In Button <==========================
            SizedBox(height: 300),
            CustomButton(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context) => CheckYourInboxScreen(),));

              },
              name: StaticString.sendResetLink,
              titleColor: AppColors.paperColor,
              buttBackgroundColor: AppColors.buttonBackgroundColor,
            ),
          ],
        ),
      ),
    );
  }
}
