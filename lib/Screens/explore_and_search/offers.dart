import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/app_small_button.dart';
import 'package:car_rental_app_design/Widgets/list_tile_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Offers extends StatelessWidget {
  const Offers({super.key});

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
                    "Offers & rewards",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: AppFontWeight.semiBold,
                      color: AppColor.midnightInk,
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              _offerCard(),
              Spacing.h10,
              _promoCode(),
              Spacing.h16,
              Container(
                width: 362,
                height: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: AppColor.white,
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.midnightInk.withOpacity(0.07),
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTileContainer(
                  bgColor: AppColor.driveBlue.withOpacity(0.12),
                  icon: AppIcons.tag,
                  iconColor: AppColor.driveBlue,
                  title: "WEEKEND20",
                  subTitle: "Fri–Sun pick-ups · ends 30 Nov",
                  trailing: AppSmallButton(
                    text: "Apply",
                    minimumSize: Size(66, 35),
                    borderRadius: 10,
                    borderColor: AppColor.driveBlue,
                    textColor: AppColor.driveBlue,
                    bgColor: AppColor.white,
                  ),
                  textColor: AppColor.driveBlue,
                ),
              ),
              Spacing.h10,
              Container(
                width: 362,
                height: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: AppColor.white,
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.midnightInk.withOpacity(0.07),
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTileContainer(
                  bgColor: AppColor.mintGreen.withOpacity(0.12),
                  icon: AppIcons.tag,
                  iconColor: AppColor.mintGreen,
                  title: "EVFIRST",
                  subTitle: "Any electric car · min. 2 days",
                  trailing: AppSmallButton(
                    text: "Apply",
                    minimumSize: Size(66, 35),
                    borderRadius: 10,
                    borderColor: AppColor.driveBlue,
                    textColor: AppColor.driveBlue,
                    bgColor: AppColor.white,
                  ),
                  textColor: AppColor.mintGreen,
                ),
              ),
              Spacing.h10,
              _promoCodeCards(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _offerCard() {
    return Container(
      width: 362,
      height: 242,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColor.midnightInk,
      ),
      child: Padding(
        padding: const EdgeInsets.all(17.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: AppColor.driveBlue,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: SvgPicture.asset(
                      AppIcons.gift,
                      width: 18,
                      height: 18,
                      color: AppColor.white,
                    ),
                  ),
                ),
                Container(
                  width: 75,
                  height: 24,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: AppColor.white.withOpacity(0.15),
                  ),
                  child: Center(
                    child: Text(
                      "£20 credit",
                      style: TextStyle(
                        fontWeight: AppFontWeight.semiBold,
                        fontSize: 11,
                        color: AppColor.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Spacing.h10,
            Text(
              "Give £20, get £20",
              style: TextStyle(
                fontSize: 22,
                fontWeight: AppFontWeight.bold,
                color: AppColor.white,
              ),
            ),
            Spacing.h16,
            Text(
              "Invite friends to Drivo. When they complete their first\ntrip, you both get £20 credit.",
              style: TextStyle(
                fontWeight: AppFontWeight.regular,
                fontSize: 13,
                color: AppColor.white.withOpacity(0.75),
              ),
            ),
            Spacing.h16,
            Container(
              width: 322,
              height: 49,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColor.white.withOpacity(0.14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "KAUSHAL-DRIVE20",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: AppFontWeight.bold,
                        color: AppColor.white,
                      ),
                    ),
                    AppSmallButton(
                      text: "Share",
                      minimumSize: Size(69, 37),
                      borderRadius: 10,
                      bgColor: AppColor.driveBlue,
                      textColor: AppColor.white,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _promoCode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Your promo codes",
          style: TextStyle(
            fontWeight: AppFontWeight.bold,
            fontSize: 18,
            color: AppColor.midnightInk,
          ),
        ),
        Text(
          "3 active",
          style: TextStyle(
            fontSize: 13,
            fontWeight: AppFontWeight.semiBold,
            color: AppColor.driveBlue,
          ),
        ),
      ],
    );
  }

  Widget _promoCodeCards() {
    return Container(
      width: 362,
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.07),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ListTileContainer(
        bgColor: AppColor.amber.withOpacity(0.12),
        icon: AppIcons.tag,
        iconColor: AppColor.amber,
        title: "LONG7",
        subTitle: "All cars · no end date",
        trailing: AppSmallButton(
          text: "Apply",
          minimumSize: Size(66, 35),
          borderRadius: 10,
          borderColor: AppColor.driveBlue,
          textColor: AppColor.driveBlue,
          bgColor: AppColor.white,
        ),
        textColor: AppColor.amber,
      ),
    );
  }
}
