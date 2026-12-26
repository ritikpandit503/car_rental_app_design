import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Resources/app_tab_bar.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/list_tile_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  bool isAged = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    _heading(),
                    Spacing.h16,
                    _card(),
                    Spacing.h16,
                    _recentSearch(),
                    Spacing.h10,
                    _recentSearchCard(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card() {
    return Container(
      width: 362,
      height: 410,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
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
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "PICK-UP",
              style: TextStyle(
                fontWeight: AppFontWeight.semiBold,
                color: AppColor.slate,
                fontSize: 11,
              ),
            ),
            Spacing.h8,
            Container(
              width: 300,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColor.cloudCanvas,
                border: Border.all(color: AppColor.iceSoft),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(
                  "Manchester Piccadilly",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: AppFontWeight.medium,
                    color: AppColor.midnightInk,
                  ),
                ),
              ),
            ),
            Spacing.h10,
            Text(
              "DROP-OFF",
              style: TextStyle(
                fontWeight: AppFontWeight.semiBold,
                color: AppColor.slate,
                fontSize: 11,
              ),
            ),
            Spacing.h8,
            Container(
              width: 300,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColor.cloudCanvas,
                border: Border.all(color: AppColor.iceSoft),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(
                  "Same as pick-up",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: AppFontWeight.medium,
                    color: AppColor.slate,
                  ),
                ),
              ),
            ),
            Spacing.h10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "FROM",
                      style: TextStyle(
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.slate,
                        fontSize: 11,
                      ),
                    ),
                    Spacing.h8,
                    Container(
                      height: 52,
                      width: 157,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: AppColor.white,
                        border: Border.all(color: AppColor.iceSoft),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            SvgPicture.asset(AppIcons.calender, width: 18),
                            Spacing.w6,
                            Text(
                              "12 Nov, 10:00",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: AppFontWeight.medium,
                                color: AppColor.midnightInk,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "UNTIL",
                      style: TextStyle(
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.slate,
                        fontSize: 11,
                      ),
                    ),
                    Spacing.h8,
                    Container(
                      height: 52,
                      width: 157,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: AppColor.white,
                        border: Border.all(color: AppColor.iceSoft),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            SvgPicture.asset(AppIcons.calender, width: 18),
                            Spacing.w6,
                            Text(
                              "15 Nov, 18:00",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: AppFontWeight.medium,
                                color: AppColor.midnightInk,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Spacing.h10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Driver aged 25+",
                  style: TextStyle(
                    fontWeight: AppFontWeight.medium,
                    color: AppColor.midnightInk,
                    fontSize: 14,
                  ),
                ),
                Switch(
                  activeTrackColor: AppColor.driveBlue,
                  value: isAged,
                  onChanged: (value) {
                    setState(() {
                      isAged = value;
                    });
                  },
                ),
              ],
            ),
            Spacing.h8,
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(362, 56),
                backgroundColor: AppColor.driveBlue,
                foregroundColor: AppColor.white,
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
                    width: 18,
                    color: AppColor.white,
                  ),
                  Spacing.w8,
                  Text(
                    "Search",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: AppFontWeight.semiBold,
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

  Widget _heading() {
    return Row(
      children: [
        AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft), bgColor: AppColor.white),
        Spacing.w95,
        Text(
          "Find a car",
          style: TextStyle(
            fontSize: 17,
            fontWeight: AppFontWeight.semiBold,
            color: AppColor.midnightInk,
          ),
        ),
      ],
    );
  }

  Widget _recentSearch() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Recent searches",
          style: TextStyle(
            fontWeight: AppFontWeight.bold,
            fontSize: 18,
            color: AppColor.midnightInk,
          ),
        ),
        Text(
          "Clear",
          style: TextStyle(
            fontSize: 13,
            fontWeight: AppFontWeight.semiBold,
            color: AppColor.driveBlue,
          ),
        ),
      ],
    );
  }

  Widget _recentSearchCard() {
    return Container(
      width: 362,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.07),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          ListTileContainer(
            bgColor: AppColor.cloudCanvas,
            icon: AppIcons.clock,
            iconColor: AppColor.slate,
            title: "Manchester Airport",
            subTitle: "5–8 Oct · 3 days",
            textColor: AppColor.midnightInk,
            trailing: SvgPicture.asset(AppIcons.chevronRight),
          ),

          ListTileContainer(
            bgColor: AppColor.cloudCanvas,
            icon: AppIcons.clock,
            iconColor: AppColor.slate,
            title: "Liverpool Lime Street",
            subTitle: "19 Sep · 1 day",
            textColor: AppColor.midnightInk,
            trailing: SvgPicture.asset(AppIcons.chevronRight),
          ),

          ListTileContainer(
            bgColor: AppColor.cloudCanvas,
            icon: AppIcons.clock,
            iconColor: AppColor.slate,
            title: "Leeds City Centre",
            subTitle: "2–4 Sep · 2 days",
            textColor: AppColor.midnightInk,
            trailing: SvgPicture.asset(AppIcons.chevronRight),
          ),
        ],
      ),
    );
  }
}
