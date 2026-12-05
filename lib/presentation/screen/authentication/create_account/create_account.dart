import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:bazaarly_app/utils/static_string/static_string.dart';
import 'package:flutter/material.dart';

class CreateAccount extends StatelessWidget {
  const CreateAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( appBar: AppBar(
      backgroundColor: AppColors.appBackgroundColor,
      title: Text(
        StaticString.login,
        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
      ),
    ),);
  }
}
