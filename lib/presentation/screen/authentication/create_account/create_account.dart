import 'package:bazaarly_app/presentation/screen/authentication/forget_password/forget_password.dart';
import 'package:bazaarly_app/presentation/screen/home_screen/home_screen.dart';
import 'package:bazaarly_app/presentation/widget/custom_button/custom_button.dart';
import 'package:bazaarly_app/presentation/widget/custom_textFormField/custom_text_form_field.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';

class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,

      ///=========================> App Bar <==========================
      appBar: AppBar(
        backgroundColor: AppColors.appBackgroundColor,
        title: Text(
          StaticString.login,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            ///===================> Create An Account Text <=======================
            SizedBox(height: 20),
            Text(
              StaticString.createAnAccount,
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
            ),

            Text(
              StaticString.useOneAccount,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),


            ///=================> Email Address Text Form Field <===================
            SizedBox(height: 43),
            Text(
              StaticString.fullName,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            SizedBox(height: 6),
            CustomTextFormField(
              hintText: StaticString.yourName,
              textEditingController: TextEditingController(),
            ),

            ///==========================> Email Address <==========================
            SizedBox(height: 12),
            Text(
              StaticString.emailAddress,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            SizedBox(height: 6),
            CustomTextFormField(
              hintText: "you@example.com",
              textEditingController: TextEditingController(),
            ),

            ///==========================> Password <==========================
            SizedBox(height: 12),
            Text(
              StaticString.password,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            SizedBox(height: 6),
            CustomTextFormField(
              hintText: StaticString.atLeast6Characters,
              textEditingController: TextEditingController(),
            ),

            ///========================> Create Account Button <==========================
            SizedBox(height: 131),
            CustomButton(
              onTap: () {
                Navigator.push(context,  MaterialPageRoute(builder: (context) => HomeScreen(),));
              },
              name: StaticString.createAccount,
              titleColor: AppColors.paperColor,
              buttBackgroundColor: AppColors.forestColor,
            ),

            ///========================> Already have an account Log In Button <==========================
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  StaticString.alreadyHaveAn,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    StaticString.login,
                    style: TextStyle(
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
