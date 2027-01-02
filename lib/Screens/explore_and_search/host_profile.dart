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

class HostProfile extends StatefulWidget {
  const HostProfile({super.key});

  @override
  State<HostProfile> createState() => _HostProfileState();
}

class _HostProfileState extends State<HostProfile> {
  List<Map<String, dynamic>> carDetails = [
    {
      "name": "Ford Mustang GT",
      "subtitle": "V8 · Auto",
      "image": AppImages.fordMustang,
      "price": "£95",
      "date": "/day",
      "ratingStar": AppIcons.star,
      "rating": "4.8",
    },
    {
      "name": "BMW M4",
      "subtitle": "Coupé · Auto",
      "image": AppImages.bmw4,
      "price": "£89",
      "date": "/day",
      "ratingStar": AppIcons.star,
      "rating": "4.9",
    },
    {
      "name": "McLaren 720S",
      "subtitle": "Supercar · Auto",
      "image": AppImages.mcLaren,
      "price": "£399",
      "date": "/day",
      "ratingStar": AppIcons.star,
      "rating": "5.0",
    },
    {
      "name": "Mercedes-AMG GT",
      "subtitle": "Coupé · Auto",
      "image": AppImages.mercedesAmg,
      "price": "£219",
      "date": "/day",
      "ratingStar": AppIcons.star,
      "rating": "4.9",
    },
    {
      "name": "Ford Mustang GT",
      "subtitle": "V8 · Auto",
      "image": AppImages.hyundaiSedan,
      "price": "£95",
      "date": "/day",
      "ratingStar": AppIcons.star,
      "rating": "4.8",
    },
    {
      "name": "Ford Mustang GT",
      "subtitle": "V8 · Auto",
      "image": AppImages.porschePanamera,
      "price": "£95",
      "date": "/day",
      "ratingStar": AppIcons.star,
      "rating": "4.8",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              _appBar(),
              Spacing.h20,
              _profileCard(),
              Spacing.h20,
              _aboutCard(),
              Spacing.h20,
              Container(
                width: 362,
                height: 132,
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
                child: Column(
                  children: [
                    ListTileContainer(
                      bgColor: AppColor.lightBlue,
                      icon: AppIcons.shield,
                      iconColor: AppColor.driveBlue,
                      title: "Identity verified",
                      textColor: AppColor.midnightInk,
                      trailing: SvgPicture.asset(
                        AppIcons.check,
                        color: AppColor.mintGreen,
                        width: 18,
                      ),
                    ),
                    Spacing.h6,
                    ListTileContainer(
                      bgColor: AppColor.lightBlue,
                      icon: AppIcons.clock,
                      iconColor: AppColor.driveBlue,
                      title: "Responds within 10 min",
                      textColor: AppColor.midnightInk,
                      trailing: SvgPicture.asset(
                        AppIcons.check,
                        color: AppColor.mintGreen,
                        width: 18,
                      ),
                    ),
                  ],
                ),
              ),
              Spacing.h20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "James’s cars",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: AppFontWeight.bold,
                      color: AppColor.midnightInk,
                    ),
                  ),
                  Text(
                    "6 cars",
                    style: TextStyle(
                      fontWeight: AppFontWeight.semiBold,
                      fontSize: 13,
                      color: AppColor.driveBlue,
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              Expanded(
                child: GridView.builder(
                  itemCount: carDetails.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisExtent: 215,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                      height: 215,
                      width: 172,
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
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 108,
                              width: 155,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                image: DecorationImage(
                                  image: AssetImage(carDetails[index]["image"]),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Spacing.h6,
                            Text(
                              carDetails[index]["name"],
                              style: TextStyle(
                                fontWeight: AppFontWeight.semiBold,
                                fontSize: 14,
                                color: AppColor.midnightInk,
                              ),
                            ),
                            Spacing.h6,
                            Text(
                              carDetails[index]["subtitle"],
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: AppFontWeight.regular,
                                color: AppColor.slate,
                              ),
                            ),
                            Spacing.h8,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      carDetails[index]["price"],
                                      style: TextStyle(
                                        color: AppColor.driveBlue,
                                        fontSize: 16,
                                        fontWeight: AppFontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      carDetails[index]["date"],
                                      style: TextStyle(
                                        color: AppColor.slate,
                                        fontWeight: AppFontWeight.medium,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      carDetails[index]["ratingStar"],
                                      color: AppColor.amber,
                                      width: 12,
                                    ),
                                    Spacing.w6,
                                    Text(
                                      carDetails[index]["rating"],
                                      style: TextStyle(
                                        fontWeight: AppFontWeight.semiBold,
                                        fontSize: 12,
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
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileCard() {
    return Container(
      width: 362,
      height: 261,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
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
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.driveBlue,
                  border: Border.all(color: AppColor.lightBlue, width: 6),
                ),
                child: Center(
                  child: Text(
                    "JM",
                    style: TextStyle(
                      color: AppColor.white,
                      fontSize: 31.68,
                      fontWeight: AppFontWeight.bold,
                    ),
                  ),
                ),
              ),
              Spacing.h2,
              Text(
                "James Miller",
                style: TextStyle(
                  fontWeight: AppFontWeight.bold,
                  fontSize: 22,
                  color: AppColor.midnightInk,
                ),
              ),
              Spacing.h6,
              Container(
                height: 24,
                width: 166,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: AppColor.lightBlue,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppIcons.shield,
                      width: 9,
                      color: AppColor.driveBlue,
                    ),
                    Spacing.w6,
                    Text(
                      "Superhost · Joined 2022",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.driveBlue,
                      ),
                    ),
                  ],
                ),
              ),
              Spacing.h12,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        "312",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: AppFontWeight.bold,
                          color: AppColor.midnightInk,
                        ),
                      ),
                      Text(
                        "Trips",
                        style: TextStyle(
                          fontWeight: AppFontWeight.medium,
                          color: AppColor.slate,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Text(
                        "4.9",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: AppFontWeight.bold,
                          color: AppColor.midnightInk,
                        ),
                      ),
                      Text(
                        "Rating",
                        style: TextStyle(
                          fontWeight: AppFontWeight.medium,
                          color: AppColor.slate,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Text(
                        "6",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: AppFontWeight.bold,
                          color: AppColor.midnightInk,
                        ),
                      ),
                      Text(
                        "Cars",
                        style: TextStyle(
                          fontWeight: AppFontWeight.medium,
                          color: AppColor.slate,
                          fontSize: 12,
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
    );
  }

  Widget _aboutCard() {
    return Container(
      width: 362,
      height: 128,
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
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "About James",
              style: TextStyle(
                fontSize: 16,
                fontWeight: AppFontWeight.bold,
                color: AppColor.midnightInk,
              ),
            ),
            Spacing.h8,
            Text(
              "Car enthusiast based in Manchester. I keep every\n car detailed, fully fuelled and ready for your trip — \njust tap to unlock.",
              style: TextStyle(
                fontWeight: AppFontWeight.regular,
                fontSize: 14,
                color: AppColor.slate,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _appBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppIconButton(
          icon: SvgPicture.asset(AppIcons.arrowLeft),
          bgColor: AppColor.white,
        ),
        Text(
          "Host",
          style: TextStyle(
            fontWeight: AppFontWeight.semiBold,
            fontSize: 17,
            color: AppColor.midnightInk,
          ),
        ),
        AppIconButton(
          icon: SvgPicture.asset(AppIcons.more),
          bgColor: AppColor.white,
        ),
      ],
    );
  }
}
