import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Widgets/app_back_button.dart';
import 'package:flutter/material.dart';

class ScanLicence extends StatelessWidget {
  const ScanLicence({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.midnightInk,
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      AppBackButton(),
                      Text(
                        "Scan licence",
                        style: TextStyle(
                          fontWeight: AppFontWeight.semiBold,
                          fontSize: 17,
                          color: AppColor.white,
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
}
