import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnBoarding1 extends StatelessWidget {
  const OnBoarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
              child: Container(
                  height: 600,
                  width: 402,
                  child: Image.asset(AppImages.tesla,fit: BoxFit.cover,))),
          Positioned.fill(child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
                Colors.transparent,
                Colors.white70,
                //Colors.white,
              ],
              end: Alignment.bottomCenter)
            ),
          )),
          Positioned(
              left: 20,
              bottom: 40,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Thousands of cars,\none tap away",style: TextStyle(
                fontSize: 30,
                fontWeight: AppFontWeight.bold,
                color: AppColor.midnightInk,
              ),),
              Spacing.h16,
              Text("From city hatchbacks to weekend SUVs — browse\nverified cars from trusted hosts near you.",style: TextStyle(
                fontSize: 15,
                fontWeight: AppFontWeight.regular,
              ),),
              Positioned(

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Step 1 of 3",style: TextStyle(
                    fontWeight: AppFontWeight.medium,
                    fontSize: 14,
                    color: AppColor.slate,
                  ),),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        foregroundColor: AppColor.white,
                        backgroundColor: AppColor.deepBlue,
                        minimumSize: Size(115, 60)
                      ),
                      onPressed: () {
                    
                  }, child: Row(
                    children: [
                      Text("Next",style: TextStyle(
                        fontSize: 16,fontWeight: AppFontWeight.semiBold,
                      ),),
                      Spacing.w8,
                      SvgPicture.asset(AppIcons.chevronRight,color: AppColor.white,)
                    ],
                  ))
                ],
              ))
            ],
          ))
        ],
      ),
    );
  }
}
