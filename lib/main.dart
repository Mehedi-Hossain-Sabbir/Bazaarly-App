 import 'package:bazaarly_app/presentation/screen/authentication/login_screen/login_screen.dart';
import 'package:bazaarly_app/presentation/screen/profile_screen/profile_screen/profile_screen.dart';
import 'package:flutter/material.dart';

void main (){
  runApp(BazaarlyApp());
}

class BazaarlyApp extends StatelessWidget {
  const BazaarlyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:LoginScreen(),
    );
  }
}
