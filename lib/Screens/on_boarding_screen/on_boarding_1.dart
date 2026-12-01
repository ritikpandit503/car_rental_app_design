import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnBoarding1 extends StatelessWidget {
  const OnBoarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 630,
                width: 412,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImages.onboardingTesla),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        Colors.white,
                      ],
                    ),
                  ),
                ),
              ),

              // Skip Button
              Positioned(
                top: 60,
                right: 24,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                    backgroundColor: AppColor.midnightInk.withOpacity(0.45),
                    foregroundColor: AppColor.white,
                  ),
                  onPressed: () {},
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: AppFontWeight.semiBold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dots
                Row(
                  children: [
                    Container(
                      width: 24,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColor.driveBlue,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Spacing.w6,
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColor.midnightInk.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Spacing.w6,
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColor.midnightInk.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),

                Spacing.h16,

                Text(
                  "Thousands of cars,\none tap away",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Spacing.h16,
                Text(
                  "From city hatchbacks to weekend SUVs — browse \nverified cars from trusted hosts near you.",
                  style: TextStyle(
                    color: AppColor.slate,
                    fontSize: 15,
                    fontWeight: AppFontWeight.regular,
                  ),
                ),
                Spacing.h30,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Step 1 of 3",style: TextStyle(
                      fontSize: 14,
                      fontWeight: AppFontWeight.medium,
                      color: AppColor.slate,
                    ),),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          foregroundColor: AppColor.white,
                          backgroundColor: AppColor.driveBlue,
                          minimumSize: Size(115, 60)
                        ),
                        onPressed: () {
                      
                    }, child: Row(
                      children: [
                        Text("Next"),
                        Spacing.w8,
                        SvgPicture.asset(AppIcons.chevronRight,color: AppColor.white,)
                      ],
                    ))
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
