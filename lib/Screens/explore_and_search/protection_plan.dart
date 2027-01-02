import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_bottom_button.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/list_tile_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProtectionPlan extends StatelessWidget {
  const ProtectionPlan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppBottomButton(
        days: "Total · 3 days",
        price: "£228",
        buttonText: "Continue",
        buttonSize: Size(273, 56),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppIconButton(
                    icon: SvgPicture.asset(AppIcons.arrowLeft),
                    bgColor: AppColor.white,
                  ),
                  Spacing.w95,
                  Text(
                    "Protection",
                    style: TextStyle(
                      fontWeight: AppFontWeight.semiBold,
                      fontSize: 17,
                      color: AppColor.midnightInk,
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              Text(
                "Choose your cover",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: AppFontWeight.bold,
                  color: AppColor.midnightInk,
                ),
              ),
              Spacing.h6,
              Text(
                "Every trip includes third-party liability. Lower your \nexcess for extra peace of mind.",
                style: TextStyle(
                  fontWeight: AppFontWeight.regular,
                  fontSize: 14,
                  color: AppColor.slate,
                ),
              ),
              Spacing.h16,
              Container(
                width: 362,
                height: 74,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColor.white,
                  border: Border.all(color: AppColor.iceSoft, width: 1),
                ),
                child: ListTileContainer(
                  bgColor: AppColor.iceSoft,
                  icon: AppIcons.shield,
                  iconColor: AppColor.driveBlue,
                  title: "Basic",
                  textColor: AppColor.midnightInk,
                  subTitle: "£1,500 excess",
                ),
              ),
              Spacing.h16,
              Container(
                height: 128,
                width: 362,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColor.white,
                  border: Border.all(color: AppColor.driveBlue, width: 2),
                ),
              ),
              Spacing.h16,
              Container(
                width: 362,
                height: 147,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColor.white,
                  border: Border.all(color: AppColor.iceSoft, width: 1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
