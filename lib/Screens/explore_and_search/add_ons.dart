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

class AddOns extends StatefulWidget {
  const AddOns({super.key});

  @override
  State<AddOns> createState() => _AddOnsState();
}

class _AddOnsState extends State<AddOns> {
  @override
  Widget build(BuildContext context) {
    bool additionalDriver = true;
    bool unlimitedMileage = true;
    bool prepaidCharge = false;
    bool phoneMount = true;
    return Scaffold(
      bottomNavigationBar: AppBottomButton(
        days: "Total · 3 days",
        price: "£300",
        buttonText: "Review booking",
        buttonSize: Size(273, 56),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              Row(
                children: [
                  AppIconButton(
                    icon: SvgPicture.asset(AppIcons.arrowLeft),
                    bgColor: AppColor.white,
                  ),
                  SizedBox(width: 110),
                  Text(
                    "Extras",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: AppFontWeight.semiBold,
                      color: AppColor.midnightInk,
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              Row(
                children: [
                  Text(
                    "Make your trip easier",
                    style: TextStyle(
                      fontWeight: AppFontWeight.bold,
                      fontSize: 22,
                      color: AppColor.midnightInk,
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              Container(
                width: 362,
                height: 400,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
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
                      bgColor: AppColor.lightBlue,
                      icon: AppIcons.user,
                      iconColor: AppColor.driveBlue,
                      title: "Additional driver",
                      textColor: AppColor.midnightInk,
                      subTitle: "£8/day · must be 25+",
                      trailing: Switch(
                        activeTrackColor: AppColor.driveBlue,
                        value: additionalDriver,
                        onChanged: (value) {
                          setState(() {
                            additionalDriver = value;
                          });
                        },
                      ),
                    ),
                    Spacing.h6,
                    ListTileContainer(
                      bgColor: AppColor.lightBlue,
                      icon: AppIcons.route,
                      iconColor: AppColor.driveBlue,
                      title: "Unlimited mileage",
                      textColor: AppColor.midnightInk,
                      subTitle: "£10/day · default 200 mi/day",
                      trailing: Switch(
                        activeTrackColor: AppColor.driveBlue,
                        value: unlimitedMileage,
                        onChanged: (value) {
                          setState(() {
                            unlimitedMileage = value;
                          });
                        },
                      ),
                    ),
                    Spacing.h6,
                    ListTileContainer(
                      bgColor: AppColor.lightBlue,
                      icon: AppIcons.users,
                      iconColor: AppColor.driveBlue,
                      title: "Child seat",
                      textColor: AppColor.midnightInk,
                      subTitle: "£6/day · ages 1–4",
                    ),
                    Spacing.h6,
                    ListTileContainer(
                      bgColor: AppColor.lightBlue,
                      icon: AppIcons.zap,
                      iconColor: AppColor.driveBlue,
                      title: "Pre-paid charge",
                      textColor: AppColor.midnightInk,
                      subTitle: "£25 · return at any level",
                      trailing: Switch(
                        inactiveTrackColor: AppColor.iceSoft,
                        value: prepaidCharge,
                        onChanged: (value) {
                          setState(() {
                            prepaidCharge = value;
                          });
                        },
                      ),
                    ),
                    Spacing.h6,
                    ListTileContainer(
                      bgColor: AppColor.lightBlue,
                      icon: AppIcons.phone,
                      iconColor: AppColor.driveBlue,
                      title: "Phone mount & cable",
                      textColor: AppColor.midnightInk,
                      subTitle: "Free",
                      trailing: Switch(
                        activeTrackColor: AppColor.driveBlue,
                        value: phoneMount,
                        onChanged: (value) {
                          setState(() {
                            phoneMount = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Spacing.h16,
              Container(
                height: 95,
                width: 362,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColor.white,
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.midnightInk.withOpacity(0.07),
                      offset: Offset(0, 4),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 15,
                    vertical: 13,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Additional driver × 3 days",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: AppFontWeight.medium,
                              color: AppColor.slate,
                            ),
                          ),
                          Text(
                            "£24",
                            style: TextStyle(
                              fontWeight: AppFontWeight.semiBold,
                              fontSize: 13,
                              color: AppColor.midnightInk,
                            ),
                          ),
                        ],
                      ),
                      Spacing.h2,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Unlimited mileage × 3 days",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: AppFontWeight.medium,
                              color: AppColor.slate,
                            ),
                          ),
                          Text(
                            "£30",
                            style: TextStyle(
                              fontWeight: AppFontWeight.semiBold,
                              fontSize: 13,
                              color: AppColor.midnightInk,
                            ),
                          ),
                        ],
                      ),
                      Spacing.h2,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Child seat × 3 days",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: AppFontWeight.medium,
                              color: AppColor.slate,
                            ),
                          ),
                          Text(
                            "£18",
                            style: TextStyle(
                              fontWeight: AppFontWeight.semiBold,
                              fontSize: 13,
                              color: AppColor.midnightInk,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
