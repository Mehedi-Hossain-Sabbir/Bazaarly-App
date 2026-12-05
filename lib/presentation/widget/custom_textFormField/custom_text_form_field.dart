 import 'package:bazaarly_app/utils/app-colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
   const CustomTextFormField({super.key, required this.textEditingController, required this.hintText});
   final TextEditingController textEditingController;
   final String hintText;

   @override
   Widget build(BuildContext context) {
     return
       TextFormField(
         controller: textEditingController,
         //style: TextStyle(color: AppColors.borderColor,),
         decoration: InputDecoration(
           focusedBorder: OutlineInputBorder(
             borderSide: BorderSide(color: AppColors.blackColor),
           ),
           enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular( 12),
             borderSide: BorderSide(color: AppColors.borderColor),
           ),
           hintText: hintText,
           border: OutlineInputBorder(
             // borderRadius: BorderRadius.all(Radius.circular(20)),
           ),
         ),
       );
   }
 }

