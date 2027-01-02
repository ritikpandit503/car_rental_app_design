import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/app_small_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CarGallery extends StatelessWidget {
  const CarGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.midnightInk,
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              _appBar(),
              Spacing.h20,
              Container(
                height: 260,
                width: 362,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    image: AssetImage(AppImages.porschePanamera),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Spacing.h16,
              Container(
                width: 362,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: AppColor.white.withOpacity(0.08),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Row(
                    children: [
                      AppSmallButton(
                        text: "Exterior",
                        minimumSize: Size(118, 38),
                        borderRadius: 11,
                        bgColor: AppColor.driveBlue,
                        textColor: AppColor.white,
                      ),
                      Spacing.w50,
                      Text(
                        "Interior",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: AppFontWeight.semiBold,
                          color: AppColor.white,
                        ),
                      ),
                      Spacing.w50,
                      Text(
                        "Details",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: AppFontWeight.semiBold,
                          color: AppColor.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Spacing.h20,
              Row(
                children: [
                  Container(
                    width: 87.5,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      image: DecorationImage(
                        image: AssetImage(AppImages.porschePanamera),
                        fit: BoxFit.cover,
                      ),
                      border: Border.all(color: AppColor.driveBlue, width: 3),
                    ),
                  ),
                  Spacing.w10,
                  Container(
                    height: 70,
                    width: 81.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      image: DecorationImage(
                        image: AssetImage(AppImages.porschePanamera),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Spacing.w10,
                  Container(
                    height: 70,
                    width: 81.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      image: DecorationImage(
                        image: AssetImage(AppImages.porschePanamera),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Spacing.w10,
                  Container(
                    height: 70,
                    width: 81.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      image: DecorationImage(
                        image: AssetImage(AppImages.porschePanamera),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.h20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 176,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      image: DecorationImage(
                        image: AssetImage(AppImages.porschePanamera),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    width: 176,
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      image: DecorationImage(
                        image: AssetImage(AppImages.porschePanamera),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.h20,
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Column(
                  children: [
                    Text("Porsche Panamera GTS",style: TextStyle(
                      fontWeight: AppFontWeight.bold,
                      fontSize: 18,
                      color: AppColor.white,
                    ),),
                    Text("Carbon black · 21 wheels · 2024",style: TextStyle(
                      fontSize: 13,
                      fontWeight: AppFontWeight.regular,
                      color: AppColor.white.withOpacity(0.60),
                    ),)

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _appBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppIconButton(
          icon: SvgPicture.asset(AppIcons.x, color: AppColor.white),
          bgColor: AppColor.white.withOpacity(0.12),
        ),

        Text(
          "1 / 8",
          style: TextStyle(
            fontWeight: AppFontWeight.semiBold,
            color: AppColor.white,
            fontSize: 17,
          ),
        ),

        AppIconButton(
          icon: SvgPicture.asset(AppIcons.share, color: AppColor.white),
          bgColor: AppColor.white.withOpacity(0.12),
        ),
      ],
    );
  }
}
