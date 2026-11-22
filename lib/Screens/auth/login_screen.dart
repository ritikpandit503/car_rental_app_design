import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:car_rental_app_design/Widgets/app_text_button.dart';
import 'package:car_rental_app_design/Widgets/app_text_field.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController userEmail = TextEditingController();
  final TextEditingController userPassword = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _appLogo(),
                // Spacing.h20,
                _appHeader(),
                Spacing.h8,
                _appSubTitle(),
                Spacing.h16,
                _loginCard(),
                Spacing.h12,
                _orDivider(),
                Spacing.h12,
                _filledButton(),


                Expanded(child: Container()),
                _bottom(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginCard() {
    return Card(
      color: Color(0XFFFFFFFF),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppTextField(
              labelText: "EMAIL ADDRESS",
              keyboardType: TextInputType.emailAddress,
              controller: userEmail,
              assetsIcon: AppIcons.mail,
              isPassword: false,
              hintText: "Kaushal@drivo.com",
            ),
            Spacing.h10,
            AppTextField(
              labelText: "PASSWORD",
              keyboardType: TextInputType.text,
              controller: userPassword,
              assetsIcon: AppIcons.lock,
              isPassword: true,
              hintText: ".......",
            ),
            Spacing.h8,
            Row(
              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Checkbox(
                  activeColor: AppColor.deepBlue,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: AppColor.iceSoft),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  focusColor: AppColor.driveBlue,
                  value: rememberMe,
                  onChanged: (value) {
                    setState(() {
                      rememberMe = value!;
                    });
                  },
                ),
                Text(
                  "Remember me",
                  style: TextStyle(fontWeight: AppFontWeight.medium),
                ),
                Spacer(),
                AppTextButton(text: "Forgot Password?"),
              ],
            ),
            Spacing.h8,
            AppButton(text: "Log in"),
          ],
        ),
      ),
    );
  }

  Widget _appLogo() {
    return SvgPicture.asset(AppIcons.appLogo);
  }

  Widget _appHeader() {
    return Text(
      "Welcome back",
      style: TextStyle(fontWeight: AppFontWeight.bold, fontSize: 30),
    );
  }

  Widget _appSubTitle() {
    return Text(
      "Log in to manage your booking and trips",
      style: TextStyle(fontWeight: AppFontWeight.regular, fontSize: 15),
    );
  }

  Widget _orDivider() {
    return Row(
      children: [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),

          child: Text(
            "Or continue with",
            style: TextStyle(
              fontSize: 13,
              fontWeight: AppFontWeight.regular,
              color: AppColor.slate,
            ),
          ),
        ),

        Expanded(child: Divider()),
      ],
    );
  }

  Widget _bottom() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
        ),
        AppTextButton(text: "Sign up"),
      ],
    );
  }

  Widget _filledButton() {
    return Row(
      children: [
        Expanded(
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Color(0XFFFFFFFF),
              foregroundColor: AppColor.midnightInk,
              side: BorderSide(color: Colors.grey.shade300, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              minimumSize: Size(175, 56),
            ),
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(AppIcons.globe, width: 18, height: 18),
                Spacing.w8,
                Text(
                  "Google",
                  style: TextStyle(
                    fontWeight: AppFontWeight.semiBold,
                    color: AppColor.midnightInk,
                  ),
                ),
              ],
            ),
          ),
        ),
        Spacing.w8,
        Expanded(
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Color(0XFFFFFFFF),
              foregroundColor: AppColor.midnightInk,
              side: BorderSide(color: Colors.grey.shade300, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              minimumSize: Size(175, 56),
            ),
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(AppIcons.appleIcon, width: 18, height: 18),
                Spacing.w8,
                Text(
                  "Apple",
                  style: TextStyle(
                    fontWeight: AppFontWeight.semiBold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
