import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Resources/app_tab_bar.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_back_button.dart';
import 'package:car_rental_app_design/Widgets/app_small_button.dart';
import 'package:car_rental_app_design/Widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategorySports extends StatefulWidget {
  const CategorySports({super.key});

  @override
  State<CategorySports> createState() => _CategorySportsState();
}

class _CategorySportsState extends State<CategorySports> {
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
              Row(
                children: [
                  AppBackButton(),
                  Spacing.w95,
                  Text(
                    "Sports cars",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: AppFontWeight.semiBold,
                      color: AppColor.midnightInk,
                    ),
                  ),
                  Spacing.w95,
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: AppColor.white,
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.midnightInk.withOpacity(0.07),
                          offset: Offset(0, 4),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(AppIcons.heart, width: 20),
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              Container(
                height: 180,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(AppImages.chevyCamaro, fit: BoxFit.cover),

                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [Color(0X0A1A3300), Color(0X0A1A33D9)],
                          ),
                        ),
                      ),

                      Positioned(
                        left: 18,
                        bottom: 18,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Weekend thrills",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: AppFontWeight.bold,
                              ),
                            ),

                            Text(
                              "24 performance cars · from £79/day",
                              style: TextStyle(
                                fontWeight: AppFontWeight.medium,
                                color: AppColor.white.withOpacity(0.85),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Spacing.h10,
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    AppSmallButton(
                      text: "All 24",
                      minimumSize: Size(60, 35),
                      borderRadius: 999,
                      bgColor: AppColor.driveBlue,
                      textColor: AppColor.white,
                    ),
                    Spacing.w8,
                    AppSmallButton(
                      text: "Coupé",
                      minimumSize: Size(75, 37),
                      borderRadius: 999,
                      bgColor: AppColor.white,
                      borderColor: AppColor.iceSoft,
                      textColor: AppColor.midnightInk,
                    ),
                    Spacing.w8,
                    AppSmallButton(
                      text: "Convertible",
                      minimumSize: Size(107, 37),
                      borderRadius: 999,
                      bgColor: AppColor.white,
                      borderColor: AppColor.iceSoft,
                      textColor: AppColor.midnightInk,
                    ),
                    Spacing.w8,
                    AppSmallButton(
                      text: "V8",
                      minimumSize: Size(52, 37),
                      borderRadius: 999,
                      bgColor: AppColor.white,
                      borderColor: AppColor.iceSoft,
                      textColor: AppColor.midnightInk,
                    ),
                  ],
                ),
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
}
