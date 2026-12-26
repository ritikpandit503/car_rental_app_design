import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:car_rental_app_design/Widgets/app_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final TextEditingController userPassword = TextEditingController();
  final TextEditingController conformPassword = TextEditingController();
  String isAgree = "tick";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              _backButton(),
              Spacing.h10,
              _heading(),
              Spacing.h8,
              _newPassword(),
              Spacing.h14,
              Column(
                children: [
                  Row(
                    children: [
                      _sliding(),
                      Spacing.w6,
                      _sliding(),
                      Spacing.w6,
                      _sliding(),
                      Spacing.w6,
                      Container(
                        width: 86,
                        height: 6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(3),
                          color: AppColor.iceSoft,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Strong password",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.mintGreen,
                      ),
                    ),
                  ),
                  Spacing.h16,
                  AppTextField(
                    keyboardType: TextInputType.text,
                    controller: conformPassword,
                    assetsIcon: AppIcons.lock,
                    hintText: "Dr1vo•••••",
                    labelText: "CONFORM PASSWORD",
                  ),
                  Spacing.h10,
                  _passwordRequiredType(),
                ],
              ),
              Expanded(child: Container()),
              AppButton(text: "Updated password"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _backButton() {
    return Row(
      children: [
        AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft), bgColor: AppColor.white),
        SizedBox(width: 90),
        Text(
          "Reset password",
          style: TextStyle(fontWeight: AppFontWeight.semiBold, fontSize: 17),
        ),
      ],
    );
  }

  Widget _heading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Set a new password",
            style: TextStyle(fontWeight: AppFontWeight.bold, fontSize: 28),
          ),
        ),
        Spacing.h8,
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Make it at least 8 characters ",
            style: TextStyle(
              fontSize: 15,
              fontWeight: AppFontWeight.regular,
              color: AppColor.slate,
            ),
          ),
        ),
      ],
    );
  }

  Widget _sliding() {
    return Container(
      width: 86,
      height: 6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        color: AppColor.mintGreen,
      ),
    );
  }

  Widget _newPassword() {
    return AppTextField(
      keyboardType: TextInputType.text,
      controller: userPassword,
      assetsIcon: AppIcons.lock,
      hintText: "Dr1vo•••••",
      isPassword: true,
      labelText: "NEW PASSWORD",
    );
  }

  Widget _passwordRequiredType() {
    return Container(
      height: 150,
      width: 362,
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.iceSoft),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: AppColor.mintGreen,
                      child: SvgPicture.asset(
                        AppIcons.check,
                        color: AppColor.white,
                      ),
                    ),
                    Spacing.w10,
                    Text(
                      "At least 8 characters",
                      style: TextStyle(
                        fontWeight: AppFontWeight.medium,
                        fontSize: 14,
                      ),
                    ),
                    Spacing.h10,
                  ],
                ),
                Spacing.h10,
                Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: AppColor.mintGreen,
                      child: SvgPicture.asset(
                        AppIcons.check,
                        color: AppColor.white,
                      ),
                    ),
                    Spacing.w10,
                    Text(
                      "Contains a number",
                      style: TextStyle(
                        fontWeight: AppFontWeight.medium,
                        fontSize: 14,
                      ),
                    ),
                    Spacing.h10,
                  ],
                ),
                Spacing.h10,
                Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: AppColor.mintGreen,
                      child: SvgPicture.asset(
                        AppIcons.check,
                        color: AppColor.white,
                      ),
                    ),
                    Spacing.w10,
                    Text(
                      "Contains a symbol",
                      style: TextStyle(
                        fontWeight: AppFontWeight.medium,
                        fontSize: 14,
                      ),
                    ),
                    Spacing.h10,
                  ],
                ),
                Spacing.h10,
                Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: AppColor.iceSoft,
                      child: SvgPicture.asset(
                        AppIcons.check,
                        color: AppColor.white,
                      ),
                    ),
                    Spacing.w10,
                    Text(
                      "At least 8 characters",
                      style: TextStyle(
                        fontWeight: AppFontWeight.medium,
                        fontSize: 14,
                      ),
                    ),
                    Spacing.h10,
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
