import 'package:bazaarly_app/presentation/screen/authentication/create_account/create_account.dart';
import 'package:bazaarly_app/presentation/screen/authentication/forget_password/forget_password.dart';
import 'package:bazaarly_app/presentation/widget/custom_button/custom_button.dart';
import 'package:bazaarly_app/presentation/widget/custom_textFormField/custom_text_form_field.dart';
import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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

            ///===================> Welcome Back Text <=======================
            SizedBox(height: 62),
            Text(
              StaticString.welcomeBack,
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w700),
            ),
            Text(
              StaticString.logInToShop,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),

            ///=================> Email Address Text Form Field <===================
            SizedBox(height: 43),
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
              hintText: "you@example.com",
              textEditingController: TextEditingController(),
            ),

            ///=======================> Forget Password Button <=========================
            SizedBox(height: 24),
            GestureDetector(
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context) => ForgetPassword(),));

              },
              child: Center(
                child: Text(
                  StaticString.forgetPassword,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),
              ),
            ),

            ///========================> Log In Button <==========================
            SizedBox(height: 185),
            CustomButton(
              onTap: () {},
              name: StaticString.login,
                titleColor: AppColors.paperColor,
                buttBackgroundColor: AppColors.buttonBackgroundColor,
            ),

            ///========================> Create An Account Button <==========================
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  StaticString.newToBazaarly,
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => CreateAccount(),));

                  },
                  child: Text(
                    StaticString.createAnAccount,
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
