import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:car_rental_app_design/Widgets/list_tile_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VerifyIdentity extends StatelessWidget {
  const VerifyIdentity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              Row(
                children: [
                  AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft), bgColor: AppColor.white),
                  Spacing.w95,
                  Text(
                    "Driver setup",
                    style: TextStyle(
                      fontWeight: AppFontWeight.semiBold,
                      fontSize: 17,
                      color: AppColor.midnightInk,
                    ),
                  ),
                ],
              ),
              Spacing.h14,
              _card1(),
              Spacing.h16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Your progress",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: AppFontWeight.bold,
                      color: AppColor.midnightInk,
                    ),
                  ),
                  Text(
                    "1 of 3 done",
                    style: TextStyle(
                      fontWeight: AppFontWeight.semiBold,
                      fontSize: 13,
                      color: AppColor.deepBlue,
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              _card2(),

              Expanded(child: Container()),
              AppButton(text: "Continue"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card1() {
    return Container(
      width: 362,
      height: 197,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0XFF3B8FFF), Color(0XFF0A5AD6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColor.white.withOpacity(0.18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(AppIcons.id, color: AppColor.white),
              ),
            ),
            Spacing.h14,
            Text(
              "Let’s get you road-ready",
              style: TextStyle(
                fontSize: 24,
                fontWeight: AppFontWeight.bold,
                color: AppColor.white,
              ),
            ),
            Spacing.h14,
            Text(
              "Three quick steps so hosts know you’re a verified\ndriver. Takes about 3 minutes.",
              style: TextStyle(
                fontWeight: AppFontWeight.regular,
                fontSize: 14,
                color: AppColor.white.withOpacity(0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card2() {
    return Container(
      height: 250,
      width: 362,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
        color: AppColor.white,
      ),
      child: Column(
        children: [
          ListTileContainer(bgColor: AppColor.mintGreen.withOpacity(0.12),
              icon: AppIcons.id,
              textColor: AppColor.midnightInk,
              iconColor: AppColor.mintGreen,
              title: "Driving licence",subTitle: "Verified · UK full licence",
      trailing: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: Size(52, 28),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        onPressed: () {},
        child: Text(
          "Done",
          style: TextStyle(
            fontSize: 11,
            fontWeight: AppFontWeight.semiBold,
            color: AppColor.mintGreen,
          ),
        ),
          )
          ),
          ListTileContainer(bgColor: AppColor.lightBlue,
              icon: AppIcons.camera,
              iconColor: AppColor.driveBlue,
              title: "Selfie check",
               textColor: AppColor.midnightInk,
               subTitle: "Match your face to your licence",
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(52, 28),
                  backgroundColor: AppColor.lightBlue,
                  foregroundColor: AppColor.deepBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Next",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                ),
              )
          ),
          ListTileContainer(bgColor: AppColor.white,
              icon: AppIcons.card,
              textColor: AppColor.midnightInk,
              iconColor: AppColor.driveBlue, title:"Payment method",
          subTitle: "Add a card for deposits",
           trailing: SvgPicture.asset(AppIcons.chevronRight,width: 18,color: AppColor.slate,),
          )
    
        ],
      ),
    );
  }
}
