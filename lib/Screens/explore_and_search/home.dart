import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Resources/app_tab_bar.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _appBar(),
                Spacing.h10,
                _searchBar(),
                Spacing.h10,
                _weekendBanner(),
                Spacing.h10,
                _category(),
                Spacing.h12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Popular near you",
                      style: TextStyle(
                        fontWeight: AppFontWeight.bold,
                        fontSize: 18,
                        color: AppColor.midnightInk,
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.driveBlue,
                      ),
                    ),
                  ],
                ),
                Spacing.h10,
                _cards(),
                Spacing.h12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Top rated this week",
                      style: TextStyle(
                        fontWeight: AppFontWeight.bold,
                        fontSize: 18,
                        color: AppColor.midnightInk,
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.driveBlue,
                      ),
                    ),
                  ],
                ),
                Spacing.h10,
                Container(
                  width: 362,
                  height: 299,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: AppColor.white,
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.midnightInk.withOpacity(0.06),
                        offset: Offset(0, 4),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(11.0),
                        child: Image.asset(
                          AppImages.porschePanamera,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 25,
                        left: 55,
                        right: 55,
                        child: Image.asset(
                          AppTabBar.pillTab,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _appBar() {
    return CustomAppBar(
      leading: CircleAvatar(
        backgroundColor: AppColor.driveBlue,
        radius: 23,
        child: Text(
          "KO",
          style: TextStyle(
            color: AppColor.white,
            fontSize: 16,
            fontWeight: AppFontWeight.bold,
          ),
        ),
      ),
      title: Text(
        "Good evening, Kaushal",
        style: TextStyle(
          fontWeight: AppFontWeight.medium,
          fontSize: 13,
          color: AppColor.slate,
        ),
      ),
      subTitle: Row(
        children: [
          SvgPicture.asset(
            AppIcons.mapPin,
            width: 15,
            color: AppColor.driveBlue,
          ),
          Spacing.w6,
          Text(
            "Sale, Manchester",
            style: TextStyle(
              fontSize: 17,
              fontWeight: AppFontWeight.bold,
              color: AppColor.midnightInk,
            ),
          ),
          Spacing.w6,
          SvgPicture.asset(
            AppIcons.chevronDown,
            color: AppColor.driveBlue,
            width: 15,
          ),
        ],
      ),
      trailing: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColor.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColor.midnightInk.withOpacity(0.03),
              blurRadius: 20,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(child: SvgPicture.asset(AppIcons.bell)),
      ),
    );
  }

  Widget _searchBar() {
    return CustomAppBar(
      title: Container(
        width: 300,
        height: 52,
        decoration: BoxDecoration(
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              color: AppColor.midnightInk.withOpacity(0.03),
              blurRadius: 20,
              offset: Offset(0, 4),
            ),
          ],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              SvgPicture.asset(AppIcons.search, width: 18),
              Spacing.w6,
              Text(
                "Search cars, brands or places",
                style: TextStyle(
                  fontWeight: AppFontWeight.regular,
                  fontSize: 15,
                  color: AppColor.slate,
                ),
              ),
            ],
          ),
        ),
      ),
      trailing: Container(
        height: 52,
        width: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColor.driveBlue,
        ),
        child: Center(
          child: SvgPicture.asset(AppIcons.slider, color: AppColor.white),
        ),
      ),
    );
  }

  Widget _cards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 171,
          height: 201,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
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
            padding: const EdgeInsets.all(8.0),
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(AppImages.bmwM4),
                Spacing.h6,
                Text(
                  "BMW M4",
                  style: TextStyle(
                    fontWeight: AppFontWeight.semiBold,
                    fontSize: 14,
                    color: AppColor.midnightInk,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  "Coupé · Auto",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: AppFontWeight.regular,
                    color: AppColor.slate,
                  ),
                ),
                Spacing.h6,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "£89",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: AppFontWeight.bold,
                              color: AppColor.driveBlue,
                            ),
                          ),
                          TextSpan(
                            text: "/day",
                            style: TextStyle(
                              fontWeight: AppFontWeight.medium,
                              fontSize: 11,
                              color: AppColor.slate,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.star,
                          color: AppColor.amber,
                          width: 12,
                        ),
                        SizedBox(width: 3),
                        Text(
                          "4.9",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: AppFontWeight.semiBold,
                            color: AppColor.midnightInk,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Container(
          width: 171,
          height: 201,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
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
            padding: const EdgeInsets.all(8.0),
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(AppImages.tesla),
                Spacing.h6,
                Text(
                  "Tesla Model 3",
                  style: TextStyle(
                    fontWeight: AppFontWeight.semiBold,
                    fontSize: 14,
                    color: AppColor.midnightInk,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  "Electric · Auto",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: AppFontWeight.regular,
                    color: AppColor.slate,
                  ),
                ),
                Spacing.h6,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "£72",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: AppFontWeight.bold,
                              color: AppColor.driveBlue,
                            ),
                          ),
                          TextSpan(
                            text: "/day",
                            style: TextStyle(
                              fontWeight: AppFontWeight.medium,
                              fontSize: 11,
                              color: AppColor.slate,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.star,
                          color: AppColor.amber,
                          width: 12,
                        ),
                        SizedBox(width: 3),
                        Text(
                          "4.8",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: AppFontWeight.semiBold,
                            color: AppColor.midnightInk,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _weekendBanner() {
    return Container(
      width: 362,
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [Color(0XFF1377FC), Color(0XFF0A4FC0)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: AppPadding.padding16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 106,
                  height: 24,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: AppColor.midnightInk.withOpacity(0.20),
                  ),
                  child: Center(
                    child: Text(
                      "WEEKEND DEAL",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.white,
                      ),
                    ),
                  ),
                ),
                Spacing.h6,
                Text(
                  "20% off\nweekend trips",
                  style: TextStyle(
                    fontWeight: AppFontWeight.bold,
                    fontSize: 22,
                    color: AppColor.white,
                  ),
                ),
                Spacing.h6,
                Text(
                  "Code WEEKEND20",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: AppFontWeight.semiBold,
                    color: AppColor.white.withOpacity(0.85),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              child: Image.asset(
                AppImages.fordMustang,
                width: 170,
                fit: BoxFit.cover,
                height: 150,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _category() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(49, 35),
              backgroundColor: AppColor.driveBlue,
              foregroundColor: AppColor.white,
            ),
            onPressed: () {},
            child: Text(
              "All",
              style: TextStyle(
                fontWeight: AppFontWeight.semiBold,
                fontSize: 13,
              ),
            ),
          ),
          Spacing.w8,
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: AppColor.midnightInk,
              minimumSize: Size(103, 37),
              side: BorderSide(color: AppColor.iceSoft),
            ),
            onPressed: () {},
            child: Row(
              children: [
                SvgPicture.asset(AppIcons.zap, width: 15),
                Spacing.w6,
                Text(
                  "Electric",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.semiBold,
                    color: AppColor.midnightInk,
                  ),
                ),
              ],
            ),
          ),
          Spacing.w8,
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: AppColor.midnightInk,
              minimumSize: Size(82, 37),
              side: BorderSide(color: AppColor.iceSoft),
            ),
            onPressed: () {},
            child: Row(
              children: [
                SvgPicture.asset(AppIcons.car, width: 15),
                Spacing.w6,
                Text(
                  "SUV",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.semiBold,
                    color: AppColor.midnightInk,
                  ),
                ),
              ],
            ),
          ),
          Spacing.w8,
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: AppColor.midnightInk,
              minimumSize: Size(98, 37),
              side: BorderSide(color: AppColor.iceSoft),
            ),
            onPressed: () {},
            child: Row(
              children: [
                SvgPicture.asset(AppIcons.crown, width: 15),
                Spacing.w6,
                Text(
                  "Luxury",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.semiBold,
                    color: AppColor.midnightInk,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
