import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AllowLocation extends StatelessWidget {
  const AllowLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Center(
            child: Column(
              children: [
                Spacing.h50,
                _location(),
                Spacing.h10,
                _heading(),
                Expanded(child: Container()),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.deepBlue,
                    foregroundColor: AppColor.white,
                    minimumSize: Size(362, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        AppIcons.navigation,
                        color: AppColor.white,
                        width: 18,
                        height: 18,
                      ),
                      Spacing.w8,
                      Text(
                        "Allow location access",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: AppFontWeight.semiBold,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacing.h8,
                Text(
                  "Not now",
                  style: TextStyle(
                    fontWeight: AppFontWeight.semiBold,
                    fontSize: 15,
                    color: AppColor.slate,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _location() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 240,
          height: 240,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(120),
            color: AppColor.lightBlue,
          ),
        ),
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(80),
            color: AppColor.sky.withOpacity(0.35),
          ),
        ),
        Container(
          height: 84,
          width: 84,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(42),
            color: AppColor.deepBlue,
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SvgPicture.asset(AppIcons.mapPin, color: AppColor.white),
          ),
        ),
      ],
    );
  }

  Widget _heading() {
    return Column(
      children: [
        Text(
          "Find cars near you",
          style: TextStyle(
            fontSize: 28,
            fontWeight: AppFontWeight.bold,
            color: AppColor.midnightInk,
          ),
        ),
        Spacing.h8,
        Text(
          "Allow location access so we can show available \ncars, pickup points and accurate trip times.",
          style: TextStyle(
            fontSize: 15,
            fontWeight: AppFontWeight.regular,
            color: AppColor.slate,
          ),
        ),
      ],
    );
  }
}
