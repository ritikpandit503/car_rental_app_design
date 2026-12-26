import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/list_tile_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CarDetails extends StatelessWidget {
  const CarDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 412,
                height: 360,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  image: DecorationImage(
                    image: AssetImage(AppImages.bmw4),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Positioned(
                top: 60,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft),
                        bgColor: AppColor.white),
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset(AppIcons.share),
                          ),
                        ),
                        Spacing.w8,
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset(AppIcons.heart),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Spacing.h16,
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                isScrollControlled: true,
                context: context,
                builder: (context) {
                  return Container(
                    width: 402,
                    height: 614,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                      color: AppColor.white,
                    ),
                    child: Padding(
                      padding: AppPadding.padding16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "BMW 4 Series Coupé",
                                style: TextStyle(
                                  fontWeight: AppFontWeight.bold,
                                  fontSize: 24,
                                  color: AppColor.midnightInk,
                                ),
                              ),
                              Container(
                                width: 100,
                                height: 35,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(12),
                                  ),
                                  color: AppColor.lightBlue,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        AppIcons.star,
                                        color: AppColor.amber,
                                        width: 14,
                                      ),
                                      Spacing.w6,
                                      Text(
                                        "4.9",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: AppFontWeight.bold,
                                          color: AppColor.midnightInk,
                                        ),
                                      ),
                                      Spacing.w6,
                                      Text(
                                        "(128)",
                                        style: TextStyle(
                                          fontWeight: AppFontWeight.medium,
                                          color: AppColor.slate,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Spacing.h8,
                          Text(
                            "M Sport · 2023 · Northern Quarter",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: AppFontWeight.regular,
                              color: AppColor.slate,
                            ),
                          ),
                          Spacing.h12,
                          Container(
                            width: 362,
                            height: 72,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: AppColor.cloudCanvas,
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                radius: 22,
                                backgroundColor: AppColor.driveBlue,
                                foregroundColor: AppColor.white,
                                child: Text(
                                  "JM",
                                  style: TextStyle(
                                    fontWeight: AppFontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              title: Text(
                                "James Miller",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: AppFontWeight.semiBold,
                                  color: AppColor.midnightInk,
                                ),
                              ),
                              subtitle: Text(
                                "312 trips · Replies in 10 min",
                                style: TextStyle(
                                  fontWeight: AppFontWeight.regular,
                                  fontSize: 12,
                                  color: AppColor.slate,
                                ),
                              ),
                              trailing: CircleAvatar(
                                backgroundColor: AppColor.driveBlue,
                                radius: 20,
                                child: SvgPicture.asset(
                                  AppIcons.message,
                                  width: 18,
                                  color: AppColor.white,
                                ),
                              ),
                            ),
                          ),
                          Spacing.h12,
                          Text(
                            "Specifications",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: AppFontWeight.bold,
                              color: AppColor.midnightInk,
                            ),
                          ),
                          Spacing.h16,
                          Row(
                            children: [
                              Container(
                                width: 83,
                                height: 112,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColor.iceSoft,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: AppColor.lightBlue,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: SvgPicture.asset(
                                            AppIcons.users,
                                            color: AppColor.driveBlue,
                                            width: 18,
                                          ),
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "Seats",
                                        style: TextStyle(
                                          fontWeight: AppFontWeight.medium,
                                          fontSize: 11,
                                          color: AppColor.slate,
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "4",
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppFontWeight.semiBold,
                                          color: AppColor.midnightInk,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Spacing.w10,
                              Container(
                                width: 83,
                                height: 112,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColor.iceSoft,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: AppColor.lightBlue,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: SvgPicture.asset(
                                            AppIcons.gear,
                                            color: AppColor.driveBlue,
                                            width: 18,
                                          ),
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "Gearbox",
                                        style: TextStyle(
                                          fontWeight: AppFontWeight.medium,
                                          fontSize: 11,
                                          color: AppColor.slate,
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "Auto",
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppFontWeight.semiBold,
                                          color: AppColor.midnightInk,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Spacing.w10,
                              Container(
                                width: 83,
                                height: 112,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColor.iceSoft,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: AppColor.lightBlue,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: SvgPicture.asset(
                                            AppIcons.fuel,
                                            color: AppColor.driveBlue,
                                            width: 18,
                                          ),
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "Fuel",
                                        style: TextStyle(
                                          fontWeight: AppFontWeight.medium,
                                          fontSize: 11,
                                          color: AppColor.slate,
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "Petrol",
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppFontWeight.semiBold,
                                          color: AppColor.midnightInk,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Spacing.w10,
                              Container(
                                width: 83,
                                height: 112,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColor.iceSoft,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: AppColor.lightBlue,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: SvgPicture.asset(
                                            AppIcons.gauge,
                                            color: AppColor.driveBlue,
                                            width: 18,
                                          ),
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "0–62",
                                        style: TextStyle(
                                          fontWeight: AppFontWeight.medium,
                                          fontSize: 11,
                                          color: AppColor.slate,
                                        ),
                                      ),
                                      Spacing.h6,
                                      Text(
                                        "4.2s",
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppFontWeight.semiBold,
                                          color: AppColor.midnightInk,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Spacing.h16,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Features",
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
                          Spacing.h16,
                          Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 117,
                                    height: 37,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color: AppColor.white,
                                      border: Border.all(
                                        color: AppColor.iceSoft,
                                        width: 1,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppIcons.bluetooth,
                                            width: 15,
                                          ),
                                          Spacing.w8,
                                          Text(
                                            "Bluetooth",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight:
                                                  AppFontWeight.semiBold,
                                              color: AppColor.midnightInk,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Spacing.w10,
                                  Container(
                                    width: 104,
                                    height: 37,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color: AppColor.white,
                                      border: Border.all(
                                        color: AppColor.iceSoft,
                                        width: 1,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppIcons.phone,
                                            width: 15,
                                          ),
                                          Spacing.w8,
                                          Text(
                                            "CarPlay",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight:
                                                  AppFontWeight.semiBold,
                                              color: AppColor.midnightInk,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Spacing.w10,
                                  Container(
                                    width: 104,
                                    height: 37,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color: AppColor.white,
                                      border: Border.all(
                                        color: AppColor.iceSoft,
                                        width: 1,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppIcons.snow,
                                            width: 15,
                                          ),
                                          Spacing.w8,
                                          Text(
                                            "Climate",
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight:
                                                  AppFontWeight.semiBold,
                                              color: AppColor.midnightInk,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Spacing.w10,
                                ],
                              ),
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
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColor.driveBlue,
              ),
              child: Center(child: Icon(Icons.menu, color: AppColor.white)),
            ),
          ),
        ],
      ),
    );
  }
}
