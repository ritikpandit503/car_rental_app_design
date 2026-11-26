import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0XFF3B8FFF), Color(0XFF0A4FC0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 80,
              left: -119,
              child: Container(
                width: 700,
                height: 700,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 1.5,
                    color: AppColor.white.withOpacity(0.12),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 170,
              left: -29,
              child: Container(
                width: 460,
                height: 460,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 1.5,
                    color: AppColor.white.withOpacity(0.12),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 240,
              left: 41,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 1.5,
                    color: AppColor.white.withOpacity(0.12),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 280,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(AppIcons.splashLogo),
                  Text(
                    "Drivo",
                    style: TextStyle(
                      fontSize: 52,
                      fontWeight: AppFontWeight.bold,
                      color: AppColor.white,
                    ),
                  ),
                  Text(
                    "Rent. Ride. Repeat.",
                    style: TextStyle(
                      fontWeight: AppFontWeight.medium,
                      fontSize: 16,
                      color: AppColor.white.withOpacity(0.85),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 820,
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Spacing.w6,
                      Container(
                        width: 24,
                        height: 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: AppColor.white,
                        ),
                      ),
                      Spacing.w6,
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                  Spacing.h14,
                  Text(
                    "Finding cars near you…",
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColor.white.withOpacity(0.80),
                      fontWeight: AppFontWeight.medium,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
