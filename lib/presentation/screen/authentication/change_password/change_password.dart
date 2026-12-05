import 'package:bazaarly_app/presentation/widget/custom_button/custom_button.dart';
import 'package:bazaarly_app/presentation/widget/custom_textFormField/custom_text_form_field.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';

class ChangePassword extends StatelessWidget {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appBackgroundColor,
        title: Text(
          StaticString.account,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      backgroundColor: AppColors.appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///===================> Change PasswordText <=======================
            SizedBox(height: 40),
            Text(
              StaticString.changePassword,
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w700),
            ),
            Text(
              StaticString.useAtLeastCharacters,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),

            ///=================> Current Password <===================
            SizedBox(height: 62),
            Text(
              StaticString.currentPassword,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            SizedBox(height: 6),
            CustomTextFormField(
              hintText: StaticString.enterCurrentPassword,
              textEditingController: TextEditingController(),
            ),

            ///=================> New Password<===================
            SizedBox(height: 18),
            Text(
              StaticString.newPassword,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            SizedBox(height: 6),
            CustomTextFormField(
              hintText: StaticString.enterNewPassword,
              textEditingController: TextEditingController(),
            ),

            ///========================> Save Password Button <==========================
            SizedBox(height: 241),
            CustomButton(
              onTap: () {
                Navigator.pop(context);

              },
              name: StaticString.savePassword,
              titleColor: AppColors.paperColor,
              buttBackgroundColor: AppColors.buttonBackgroundColor,
            ),
          ],
        ),
      ),
    );
  }
}
