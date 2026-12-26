import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:car_rental_app_design/Widgets/app_small_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FiltersSheet extends StatefulWidget {
  const FiltersSheet({super.key});

  @override
  State<FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends State<FiltersSheet> {
  double price = 75;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [_audi(), Spacing.h30, _bottomSheet()],
          ),
        ),
      ),
    );
  }

  Widget _audi() {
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
                    AppImages.audi,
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
                      "Audi",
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
                                text: "£272",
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

  Widget _bottomSheet() {
    return IconButton(
      onPressed: () {
        showModalBottomSheet(
          isScrollControlled: true,
          showDragHandle: true,
          context: context,
          builder: (context) {
            return Container(
              width: 402,
              height: 656,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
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
                padding: AppPadding.screenPadding,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Filters",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: AppFontWeight.bold,
                            color: AppColor.midnightInk,
                          ),
                        ),
                        Text(
                          "Reset all",
                          style: TextStyle(
                            fontWeight: AppFontWeight.semiBold,
                            fontSize: 14,
                            color: AppColor.driveBlue,
                          ),
                        ),
                      ],
                    ),
                    Spacing.h10,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Price per day",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: AppFontWeight.semiBold,
                                color: AppColor.midnightInk,
                              ),
                            ),
                            Text(
                              "£30 – £120",
                              style: TextStyle(
                                fontWeight: AppFontWeight.bold,
                                fontSize: 15,
                                color: AppColor.driveBlue,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          activeColor: AppColor.driveBlue,
                          min: 30,
                          max: 120,
                          value: price,
                          onChanged: (value) {
                            setState(() {
                              price = value;
                            });
                          },
                        ),
                        Spacing.h10,
                        Text(
                          "Car type",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: AppFontWeight.semiBold,
                            color: AppColor.midnightInk,
                          ),
                        ),
                        Spacing.h10,
                        Row(
                          children: [
                            AppSmallButton(
                              text: "Saloon",
                              minimumSize: Size(78, 37),
                              borderRadius: 999,
                              textColor: AppColor.midnightInk,
                              borderColor: AppColor.iceSoft,
                              bgColor: AppColor.white,
                            ),
                            Spacing.w8,
                            AppSmallButton(
                              text: "SUV",
                              minimumSize: Size(59, 35),
                              borderRadius: 999,
                              bgColor: AppColor.driveBlue,
                              textColor: AppColor.white,
                            ),
                            Spacing.w8,
                            AppSmallButton(
                              text: "Coupe",
                              minimumSize: Size(73, 35),
                              borderRadius: 999,
                              bgColor: AppColor.driveBlue,
                              textColor: AppColor.white,
                            ),
                            Spacing.w8,
                            AppSmallButton(
                              text: "Estate",
                              minimumSize: Size(75, 37),
                              borderRadius: 999,
                              bgColor: AppColor.white,
                              textColor: AppColor.midnightInk,
                              borderColor: AppColor.iceSoft,
                            ),
                          ],
                        ),
                        Spacing.h8,
                        Row(
                          children: [
                            AppSmallButton(
                              text: "Convertible",
                              minimumSize: Size(107, 37),
                              borderRadius: 999,
                              textColor: AppColor.midnightInk,
                              bgColor: AppColor.white,
                              borderColor: AppColor.iceSoft,
                            ),
                            Spacing.w8,
                            AppSmallButton(
                              text: "Van",
                              minimumSize: Size(58, 37),
                              borderRadius: 999,
                              textColor: AppColor.midnightInk,
                              bgColor: AppColor.white,
                              borderColor: AppColor.iceSoft,
                            ),
                          ],
                        ),
                        Spacing.h14,
                        Text(
                          "Transmission",
                          style: TextStyle(
                            fontWeight: AppFontWeight.semiBold,
                            fontSize: 15,
                            color: AppColor.midnightInk,
                          ),
                        ),
                        Spacing.h10,
                        Container(
                          width: 362,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: AppColor.cloudCanvas,
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.midnightInk.withOpacity(0.07),
                                blurRadius: 20,
                                offset: Offset(0, 7),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppSmallButton(
                                  text: "Automatic",
                                  borderRadius: 11,
                                  minimumSize: Size(118, 40),
                                  textColor: AppColor.midnightInk,
                                  bgColor: AppColor.white,
                                ),
                                Spacing.w50,
                                Center(
                                  child: Text(
                                    "Manual",
                                    style: TextStyle(
                                      fontWeight: AppFontWeight.semiBold,
                                      color: AppColor.slate,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Center(
                                    child: Text(
                                      "Any",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: AppFontWeight.semiBold,
                                        color: AppColor.slate,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Spacing.h10,
                        Text(
                          "Fuel",
                          style: TextStyle(
                            fontWeight: AppFontWeight.semiBold,
                            color: AppColor.midnightInk,
                            fontSize: 15,
                          ),
                        ),
                        Spacing.h10,
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              AppSmallButton(
                                text: "Electric",
                                minimumSize: Size(80, 35),
                                borderRadius: 999,
                                bgColor: AppColor.driveBlue,
                                textColor: AppColor.white,
                              ),
                              Spacing.w6,
                              AppSmallButton(
                                text: "Hybrid",
                                minimumSize: Size(73, 35),
                                borderRadius: 999,
                                bgColor: AppColor.driveBlue,
                                textColor: AppColor.white,
                              ),
                              Spacing.w6,
                              AppSmallButton(
                                text: "Petrol",
                                minimumSize: Size(72, 37),
                                borderRadius: 999,
                                bgColor: AppColor.white,
                                textColor: AppColor.midnightInk,
                                borderColor: AppColor.iceSoft,
                              ),
                              Spacing.w6,
                              AppSmallButton(
                                text: "Diesel",
                                minimumSize: Size(73, 37),
                                borderRadius: 999,
                                textColor: AppColor.midnightInk,
                                bgColor: AppColor.white,
                                borderColor: AppColor.iceSoft,
                              ),
                            ],
                          ),
                        ),
                        Spacing.h10,
                        Text(
                          "Seats",
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColor.midnightInk,
                            fontWeight: AppFontWeight.semiBold,
                          ),
                        ),
                        Spacing.h10,
                        Row(
                          children: [
                            AppSmallButton(
                              text: "2",
                              minimumSize: Size(43, 37),
                              borderRadius: 999,
                              bgColor: AppColor.white,
                              textColor: AppColor.midnightInk,
                              borderColor: AppColor.iceSoft,
                            ),
                            Spacing.w8,
                            AppSmallButton(
                              text: "4",
                              minimumSize: Size(43, 37),
                              borderRadius: 999,
                              bgColor: AppColor.white,
                              borderColor: AppColor.iceSoft,
                              textColor: AppColor.midnightInk,
                            ),
                            Spacing.w8,
                            AppSmallButton(
                              text: "5",
                              minimumSize: Size(41, 35),
                              borderRadius: 999,
                              bgColor: AppColor.driveBlue,
                              textColor: AppColor.white,
                            ),
                            Spacing.w8,
                            AppSmallButton(
                              text: "7+",
                              minimumSize: Size(49, 37),
                              borderRadius: 999,
                              bgColor: AppColor.white,
                              textColor: AppColor.midnightInk,
                              borderColor: AppColor.iceSoft,
                            ),
                          ],
                        ),
                        Spacing.h20,
                        Center(child: AppButton(text: "Show 32 cars")),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      icon: Container(
        height: 44,
        width: 44,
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
          child: SvgPicture.asset(AppIcons.slider, color: AppColor.white),
        ),
      ),
    );
  }
}
