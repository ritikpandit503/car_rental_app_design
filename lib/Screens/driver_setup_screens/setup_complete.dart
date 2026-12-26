import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/list_tile_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SetupComplete extends StatelessWidget {
  const SetupComplete({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacing.h30,
              SvgPicture.asset(AppIcons.successTick),
              Spacing.h10,
             _heading(),
              Spacing.h30,
              _card(),

              Expanded(child: Container()),
            _button(),
            ],
          ),
        ),
      ),
    );
  }
  Widget _card(){
    return Container(
      width: 362,
      height: 206,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.04),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
        color: AppColor.cloudCanvas,
      ),
      child: Column(
        children: [
          ListTileContainer(
            bgColor: AppColor.white,
            icon: AppIcons.id,
            textColor: AppColor.midnightInk,
            iconColor: AppColor.deepBlue,
            title: "Licence verified",
            trailing: SvgPicture.asset(
              AppIcons.check,
              width: 18,
              color: AppColor.mintGreen,
            ),
          ),
          ListTileContainer(
            bgColor: AppColor.white,
            icon: AppIcons.camera,
            textColor: AppColor.midnightInk,
            iconColor: AppColor.driveBlue,
            title: "Identity confirmed",
            trailing: SvgPicture.asset(
              AppIcons.check,
              width: 18,
              color: AppColor.mintGreen,
            ),
          ),
          ListTileContainer(
            bgColor: AppColor.white,
            icon: AppIcons.card,
            textColor: AppColor.midnightInk,
            iconColor: AppColor.driveBlue,
            title: "Visa •• 4417 added",
            trailing: SvgPicture.asset(
              AppIcons.check,
              width: 18,
              color: AppColor.mintGreen,
            ),
          ),
        ],
      ),
    );
  }
  Widget _heading(){
    return Column(
      children: [
        Text(
          "You’re all set, Kaushal!",
          style: TextStyle(
            fontSize: 28,
            fontWeight: AppFontWeight.bold,
            color: AppColor.midnightInk,
          ),
        ),
        Spacing.h8,
        Text(
          "Your driver profile is verified. Time to find your first\nride.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: AppFontWeight.regular,
            fontSize: 15,
            color: AppColor.slate,
          ),
        ),
      ],
    );
  }
  Widget _button(){
   return Row(
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(362, 56),
            backgroundColor: AppColor.driveBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),

          onPressed: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppIcons.search,
                color: AppColor.white,
                width: 18,
              ),
              Spacing.w8,
              Text(
                "Start exploring",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: AppFontWeight.semiBold,
                  color: AppColor.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
