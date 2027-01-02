import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_bottom_button.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/list_tile_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PickupReturn extends StatefulWidget {
  const PickupReturn({super.key});

  @override
  State<PickupReturn> createState() => _PickupReturnState();
}

class _PickupReturnState extends State<PickupReturn> {
  bool isLocation = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:  AppBottomButton(days: "Total · 3 days",
          price: "£192",
          buttonText: "Continue",
          buttonSize: Size(270, 56)),
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              _appBar(),
              Spacing.h20,
              _mapPreview(),
              Spacing.h16,
              Row(
                children: [
                  Text(
                    "Pick-up option",
                    style: TextStyle(
                      fontWeight: AppFontWeight.bold,
                      fontSize: 18,
                      color: AppColor.midnightInk,
                    ),
                  ),
                ],
              ),
              Spacing.h16,
              _pickUpOption(),
              Spacing.h16,
              _location(),


            ],
          ),
        ),
      ),
    );
  }

  Widget _appBar() {
    return Row(
      children: [
        AppIconButton(
          icon: SvgPicture.asset(AppIcons.arrowLeft),
          bgColor: AppColor.white,
        ),
        Spacing.w95,
        Text(
          "Pick-up & return",
          style: TextStyle(
            fontSize: 17,
            fontWeight: AppFontWeight.semiBold,
            color: AppColor.midnightInk,
          ),
        ),
      ],
    );
  }

  Widget _mapPreview() {
    return Container(
      width: 362,
      height: 150,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.mapPreview),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _pickUpOption() {
    return Column(
      children: [
        Container(
          width: 362,
          height: 81,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColor.driveBlue, width: 2),
          ),
          child: ListTileContainer(
            bgColor: AppColor.lightBlue,
            icon: AppIcons.mapPin,
            iconColor: AppColor.driveBlue,
            title: "Host location",
            textColor: AppColor.midnightInk,
            subTitle: "Tib Street, Northern Quarter · 0.8 mi",
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.driveBlue, width: 6),
                  ),
                ),
                Spacing.h6,
                Text(
                  "Free",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.bold,
                    color: AppColor.mintGreen,
                  ),
                ),
              ],
            ),
          ),
        ),
        Spacing.h12,
        Container(
          width: 362,
          height: 81,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColor.iceSoft, width: 1),
          ),
          child: ListTileContainer(
            bgColor: AppColor.lightBlue,
            icon: AppIcons.car,
            iconColor: AppColor.driveBlue,
            title: "Deliver to my address",
            textColor: AppColor.midnightInk,
            subTitle: "Sale, Manchester M33",
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.iceSoft, width: 1.5),
                  ),
                ),
                Spacing.h6,
                Text(
                  "+£15",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.bold,
                    color: AppColor.midnightInk,
                  ),
                ),
              ],
            ),
          ),
        ),
        Spacing.h12,
        Container(
          width: 362,
          height: 81,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColor.iceSoft, width: 1),
          ),
          child: ListTileContainer(
            bgColor: AppColor.lightBlue,
            icon: AppIcons.navigation,
            iconColor: AppColor.driveBlue,
            title: "Manchester Airport T2",
            textColor: AppColor.midnightInk,
            subTitle: "Meet at short-stay car park",
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.iceSoft, width: 1.5),
                  ),
                ),
                Spacing.h6,
                Text(
                  "+£25",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: AppFontWeight.bold,
                    color: AppColor.midnightInk,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

 Widget _location() {
    return Container(
      width: 362,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.03),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Text(
                  "Return to same location",
                  style: TextStyle(
                    fontWeight: AppFontWeight.semiBold,
                    fontSize: 15,
                    color: AppColor.midnightInk,
                  ),
                ),
                Spacing.h2,
                Text(
                  "Drop off where you picked up",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: AppFontWeight.regular,
                    color: AppColor.slate,
                  ),
                ),
              ],
            ),
            Switch(
              activeTrackColor: AppColor.driveBlue,
              value: isLocation,
              onChanged: (value) {
                setState(() {
                  isLocation = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
 
}
