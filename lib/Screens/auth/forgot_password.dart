import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  String selectedOption = "email";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              _backButton(),
              Spacing.h16,
              Row(children: [SvgPicture.asset(AppIcons.heroLock)]),
              Spacing.h10,

              _heading(),
              Spacing.h14,
              _userLoginMethod(),

              Expanded(child: Container()),
              AppButton(text: "Send reset link"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heading() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Forgot Password?",
          style: TextStyle(
            fontSize: 28,
            fontWeight: AppFontWeight.bold,
            color: AppColor.midnightInk,
          ),
        ),
        Spacing.h8,
        Text(
          "Choose how you’d like to receive your reset link.",
          style: TextStyle(
            fontWeight: AppFontWeight.regular,
            fontSize: 15,
            color: AppColor.slate,
          ),
        ),
      ],
    );
  }

  Widget _userLoginMethod() {
    return Column(
      children: [
        Container(
          width: 362,
          height: 85,
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(width: 1.5, color: AppColor.iceSoft),
          ),
          child: ListTile(
            leading: Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: Color(0XFFE6F0FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  AppIcons.mail,
                  color: AppColor.deepBlue,
                ),
              ),
            ),
            title: Text(
              "Via email",
              style: TextStyle(
                fontSize: 15,
                fontWeight: AppFontWeight.semiBold,
              ),
            ),
            subtitle: Text(
              "ka•••@drivo.app",
              style: TextStyle(fontSize: 12, fontWeight: AppFontWeight.regular),
            ),
            trailing: Radio(
              side: BorderSide(
                width: 1.5,
                color: selectedOption == "email"
                    ? AppColor.deepBlue
                    : AppColor.iceSoft,
              ),
              value: "email",
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() {
                  selectedOption = value!;
                });
              },
            ),
          ),
        ),
        Spacing.h14,
        Container(
          width: 362,
          height: 85,
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(width: 1.5, color: AppColor.iceSoft),
          ),
          child: ListTile(
            leading: Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: Color(0XFFE6F0FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  AppIcons.message,
                  color: AppColor.deepBlue,
                ),
              ),
            ),
            title: Text(
              "Via SMS",
              style: TextStyle(
                fontSize: 15,
                color: AppColor.slate,
                fontWeight: AppFontWeight.semiBold,
              ),
            ),
            subtitle: Text(
              "+44 •••• ••0123",
              style: TextStyle(
                fontSize: 12,
                color: AppColor.slate,
                fontWeight: AppFontWeight.regular,
              ),
            ),
            trailing: Radio(
              side: BorderSide(
                width: 1.5,
                color: selectedOption == "sms"
                    ? AppColor.deepBlue
                    : AppColor.iceSoft,
              ),
              value: "sms",
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() {
                  selectedOption = value!;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _backButton() {
    return Row(children: [AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft),
        bgColor: AppColor.white)]);
  }
}
