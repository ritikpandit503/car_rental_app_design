import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Center(
            child: Column(
              children: [
                Row(
                  children: [
                    AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft),
                        bgColor: AppColor.white),

                    SizedBox(width: 100),
                    Text(
                      "Verification",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                    ),
                  ],
                ),
                Spacing.h16,
                SvgPicture.asset(AppIcons.heroIcon),
                Spacing.h8,
                Text(
                  "Check your phone",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: AppFontWeight.bold,
                    color: AppColor.midnightInk,
                  ),
                ),
                Spacing.h8,
                Text(
                  "We sent a 4-digit code to \n     +44 7700 900123",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: AppFontWeight.regular,
                    color: AppColor.slate,
                  ),
                ),
                Spacing.h14,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _otpRequired(),
                    _otpRequired(),
                    _otpRequired(),
                    _otpRequired(),
                  ],
                ),
                Spacing.h8,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't get it?",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: AppFontWeight.regular,
                      ),
                    ),
                    AppTextButton(text: "Resend in 0:24"),
                  ],
                ),
                Expanded(child: Container()),
                AppButton(text: "Verify & Continue"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _otpRequired() {
    return Container(
      height: 72,
      width: 68,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Color(0XFFFFFFFF),
        border: Border.all(color: AppColor.iceSoft),
      ),
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(border: InputBorder.none),
        style: TextStyle(fontWeight: AppFontWeight.bold, fontSize: 28),
      ),
    );
  }
}
