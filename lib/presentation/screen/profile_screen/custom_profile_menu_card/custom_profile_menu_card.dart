import 'package:bazaarly_app/utils/app-colors/app_colors.dart';

import 'package:flutter/material.dart';

class CustomProfileMenuCard extends StatelessWidget {
  const CustomProfileMenuCard({super.key, required this.title, required this.subTitle, required this.onTab});
  final String title;
  final String subTitle;
  final VoidCallback onTab;
  @override
  Widget build(BuildContext context) {
    return        SizedBox(
      width: 354,
      height: 80,
      child: Card(
        color: AppColors.colorOat,
        child: Padding(
          padding: const EdgeInsets.only(top: 12,left: 16,right: 15,bottom:12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                spacing: 2,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),),
                  Text(subTitle,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),),
                ],
              ),
              GestureDetector(
                  onTap:onTab ,
                  child: Icon(Icons.arrow_forward_ios_sharp))
            ],
          ),
        ),
      ),
    );
  }
}
