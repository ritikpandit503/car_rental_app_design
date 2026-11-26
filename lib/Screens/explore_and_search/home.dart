import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: SafeArea(child: Padding(padding: AppPadding.screenPadding,child: Column(
      children: [
        Container(
          width: 362,
          height: 46,
          child: ListTile(
            leading: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(shape: BoxShape.circle,color: AppColor.driveBlue),
              child: Text("KO",
                textAlign: TextAlign.center,
                style: TextStyle(
                fontWeight: AppFontWeight.bold,
                fontSize: 16,
                  color: AppColor.white,
              ),),
              
            )
          ),
        )
      ],
    ),)),
    );
  }
}
