import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Resources/app_tab_bar.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Image.asset(AppTabBar.exploreTab),
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _appBar(),
                Spacing.h14,
                _categoryRow(),
                Spacing.h14,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "48 cars available",
                      style: TextStyle(
                        fontWeight: AppFontWeight.bold,
                        fontSize: 16,
                        color: AppColor.midnightInk,
                      ),
                    ),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.map,
                          width: 16,
                          color: AppColor.driveBlue,
                        ),
                        Spacing.w6,
                        Text(
                          "Map view",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: AppFontWeight.semiBold,
                            color: AppColor.driveBlue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacing.h16,
                _teslaCard(),
                Spacing.h14,
                _bmwM5Card(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _appBar() {
    return Row(
      children: [
        AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft), bgColor: AppColor.white),
        Spacing.w10,
        Container(
          height: 65,
          width: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColor.white,
            boxShadow: [
              BoxShadow(
                color: AppColor.midnightInk.withOpacity(0.07),
                blurRadius: 20,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Manchester Piccadilly",
                  style: TextStyle(
                    fontWeight: AppFontWeight.semiBold,
                    fontSize: 15,
                    color: AppColor.midnightInk,
                  ),
                ),
                Text(
                  "Thu 12 Nov – Sun 15 Nov · 3 days",
                  style: TextStyle(
                    color: AppColor.slate,
                    fontWeight: AppFontWeight.regular,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        Spacing.w10,
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: AppColor.driveBlue,
            boxShadow: [
              BoxShadow(
                color: AppColor.midnightInk.withOpacity(0.07),
                offset: Offset(0, 4),
                blurRadius: 20,
              ),
            ],
          ),
          child: Center(
            child: SvgPicture.asset(
              AppIcons.slider,
              color: AppColor.white,
              width: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _categoryRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Container(
            width: 126,
            height: 35,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: AppColor.driveBlue,
            ),
            child: Center(
              child: Text(
                "Recommended",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: AppFontWeight.semiBold,
                  color: AppColor.white,
                ),
              ),
            ),
          ),
          Spacing.w8,
          Container(
            width: 114,
            height: 37,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: AppColor.white,
              border: Border.all(color: AppColor.iceSoft),
            ),
            child: Center(
              child: Text(
                "Lowest price",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: AppFontWeight.semiBold,
                  color: AppColor.midnightInk,
                ),
              ),
            ),
          ),
          Spacing.w8,
          Container(
            width: 93,
            height: 37,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: AppColor.white,
              border: Border.all(color: AppColor.iceSoft),
            ),
            child: Center(
              child: Text(
                "Top rated",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: AppFontWeight.semiBold,
                  color: AppColor.midnightInk,
                ),
              ),
            ),
          ),
          Spacing.w8,
          Container(
            width: 84,
            height: 37,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: AppColor.white,
              border: Border.all(color: AppColor.iceSoft),
            ),
            child: Center(
              child: Text(
                "Nearest",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: AppFontWeight.semiBold,
                  color: AppColor.midnightInk,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _teslaCard() {
    return Container(
      width: 362,
      height: 299,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.06),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    AppImages.tesla,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    height: 26,
                    width: 103,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: AppColor.midnightInk.withOpacity(0.75),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppIcons.zap,
                          width: 12,
                          color: AppColor.white,
                        ),
                        Spacing.w6,
                        Text(
                          "Instant book",
                          style: TextStyle(
                            fontWeight: AppFontWeight.semiBold,
                            color: AppColor.white,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColor.white,
                    child: SvgPicture.asset(AppIcons.heart, width: 18),
                  ),
                ),
              ],
            ),
            Spacing.h8,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tesla Model 3 Long Range",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.midnightInk,
                      ),
                    ),
                    Container(
                      width: 53,
                      height: 27,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColor.lightBlue,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppIcons.star,
                            width: 13,
                            color: AppColor.amber,
                          ),
                          Spacing.w6,
                          Text(
                            "4.8",
                            style: TextStyle(
                              fontWeight: AppFontWeight.semiBold,
                              fontSize: 13,
                              color: AppColor.midnightInk,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Spacing.h2,
                Text(
                  "Electric · 2024 · 0.8 mi away",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.regular,
                    color: AppColor.slate,
                  ),
                ),
                Spacing.h12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.users, width: 15),
                        Spacing.w6,
                        Text(
                          "5 seats",
                          style: TextStyle(
                            fontWeight: AppFontWeight.medium,
                            fontSize: 12,
                            color: AppColor.slate,
                          ),
                        ),
                        Spacing.w10,
                        SvgPicture.asset(AppIcons.gear, width: 15),
                        Spacing.w6,
                        Text(
                          "Auto",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: AppFontWeight.medium,
                            color: AppColor.slate,
                          ),
                        ),
                        Spacing.w10,
                        SvgPicture.asset(AppIcons.fuel, width: 15),
                        Spacing.w6,
                        Text(
                          "Electric",
                          style: TextStyle(
                            fontWeight: AppFontWeight.medium,
                            fontSize: 12,
                            color: AppColor.slate,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "£72",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: AppFontWeight.bold,
                                  color: AppColor.driveBlue,
                                ),
                              ),
                              TextSpan(
                                text: "/day",
                                style: TextStyle(
                                  fontWeight: AppFontWeight.medium,
                                  fontSize: 12,
                                  color: AppColor.slate,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bmwM5Card() {
    return Container(
      width: 362,
      height: 299,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.06),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    AppImages.bmwM5,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    height: 26,
                    width: 103,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: AppColor.midnightInk.withOpacity(0.75),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppIcons.zap,
                          width: 12,
                          color: AppColor.white,
                        ),
                        Spacing.w6,
                        Text(
                          "Instant book",
                          style: TextStyle(
                            fontWeight: AppFontWeight.semiBold,
                            color: AppColor.white,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColor.white,
                    child: SvgPicture.asset(AppIcons.heart, width: 18),
                  ),
                ),
              ],
            ),
            Spacing.h8,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "BMW M5 Competition",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.midnightInk,
                      ),
                    ),
                    Container(
                      width: 53,
                      height: 27,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColor.lightBlue,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppIcons.star,
                            width: 13,
                            color: AppColor.amber,
                          ),
                          Spacing.w6,
                          Text(
                            "4.9",
                            style: TextStyle(
                              fontWeight: AppFontWeight.semiBold,
                              fontSize: 13,
                              color: AppColor.midnightInk,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Spacing.h2,
                Text(
                  "Saloon · 2023 · 1.4 mi away",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.regular,
                    color: AppColor.slate,
                  ),
                ),
                Spacing.h12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.users, width: 15),
                        Spacing.w6,
                        Text(
                          "5 seats",
                          style: TextStyle(
                            fontWeight: AppFontWeight.medium,
                            fontSize: 12,
                            color: AppColor.slate,
                          ),
                        ),
                        Spacing.w10,
                        SvgPicture.asset(AppIcons.gear, width: 15),
                        Spacing.w6,
                        Text(
                          "Auto",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: AppFontWeight.medium,
                            color: AppColor.slate,
                          ),
                        ),
                        Spacing.w10,
                        SvgPicture.asset(AppIcons.fuel, width: 15),
                        Spacing.w6,
                        Text(
                          "Electric",
                          style: TextStyle(
                            fontWeight: AppFontWeight.medium,
                            fontSize: 12,
                            color: AppColor.slate,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "£129",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: AppFontWeight.bold,
                                  color: AppColor.driveBlue,
                                ),
                              ),
                              TextSpan(
                                text: "/day",
                                style: TextStyle(
                                  fontWeight: AppFontWeight.medium,
                                  fontSize: 12,
                                  color: AppColor.slate,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
