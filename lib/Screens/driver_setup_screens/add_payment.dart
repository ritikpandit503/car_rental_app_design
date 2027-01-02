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

class AddPayment extends StatefulWidget {
  const AddPayment({super.key});

  @override
  State<AddPayment> createState() => _AddPaymentState();
}

class _AddPaymentState extends State<AddPayment> {
  final TextEditingController userId = TextEditingController();
  bool isDefaultPayment = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppPadding.screenPadding,
          child: Column(
            children: [
              _heading(),
              Spacing.h20,
              _card(),
              Spacing.h16,
              _cardNumber(),
              Spacing.h16,
              _expiry(),
              Spacing.h16,
              _defaultPayment(),
              Spacing.h10,
              _shield(),
              Expanded(child: Container()),
              AppButton(text: "Save card"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card() {
    return Container(
      width: 362,
      height: 206,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0XFF0B1B33), Color(0XFF1A4E9E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Drivo Pay",
                  style: TextStyle(
                    fontWeight: AppFontWeight.bold,
                    fontSize: 16,
                    color: AppColor.white,
                  ),
                ),
                SvgPicture.asset(AppIcons.card, color: AppColor.sky),
              ],
            ),
            Spacing.h30,
            Text(
              "••••  ••••  ••••  4417",
              style: TextStyle(
                fontSize: 22,
                fontWeight: AppFontWeight.semiBold,
                color: AppColor.white,
              ),
            ),
            Spacing.h30,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "CARD HOLDER",
                      style: TextStyle(
                        fontWeight: AppFontWeight.semiBold,
                        fontSize: 10,
                        color: AppColor.white.withOpacity(0.60),
                      ),
                    ),
                    Spacing.h8,
                    Text(
                      "KAUSHAL OZA",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.white,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "EXPIRES",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: AppFontWeight.semiBold,
                        color: AppColor.white.withOpacity(0.60),
                      ),
                    ),
                    Spacing.h8,
                    Text(
                      "08 / 29",
                      style: TextStyle(
                        fontWeight: AppFontWeight.semiBold,
                        fontSize: 14,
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
    );
  }

  Widget _cardNumber() {
    return AppTextField(
      keyboardType: TextInputType.number,
      controller: userId,
      assetsIcon: AppIcons.card,
      hintText: "4532  7788  1290  4417",
      labelText: "CARD NUMBER",
    );
  }

  Widget _defaultPayment() {
    return Container(
      width: 362,
      height: 60,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.04),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(16),
        color: AppColor.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Set as default payment",
              style: TextStyle(
                fontSize: 15,
                fontWeight: AppFontWeight.medium,
                color: AppColor.midnightInk,
              ),
            ),
            Switch(
              activeTrackColor: AppColor.deepBlue,
              value: isDefaultPayment,
              onChanged: (value) {
                setState(() {
                  isDefaultPayment = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _expiry() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "EXPIRY",
              style: TextStyle(
                fontSize: 11,
                fontWeight: AppFontWeight.semiBold,
                color: AppColor.slate,
              ),
            ),
            Spacing.h8,
            Container(
              width: 175,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColor.white,
                border: Border.all(width: 1, color: AppColor.iceSoft),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    SvgPicture.asset(AppIcons.calender, width: 18),
                    Spacing.w10,
                    Text(
                      "08 / 29",
                      style: TextStyle(
                        fontWeight: AppFontWeight.medium,
                        fontSize: 15,
                        color: AppColor.midnightInk,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "CVV",
              style: TextStyle(
                fontSize: 11,
                fontWeight: AppFontWeight.semiBold,
                color: AppColor.slate,
              ),
            ),
            Spacing.h8,
            Container(
              width: 175,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: AppColor.white,
                border: Border.all(width: 1, color: AppColor.iceSoft),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    SvgPicture.asset(AppIcons.lock, width: 18),
                    Spacing.w10,
                    Text(
                      "•••",
                      style: TextStyle(
                        fontWeight: AppFontWeight.medium,
                        fontSize: 15,
                        color: AppColor.midnightInk,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _heading() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppIconButton(
          icon: SvgPicture.asset(AppIcons.arrowLeft),
          bgColor: AppColor.white,
        ),
        Text(
          "Add payment",
          style: TextStyle(
            fontWeight: AppFontWeight.semiBold,
            fontSize: 17,
            color: AppColor.deepBlue,
          ),
        ),
        Text(
          "3 of 3",
          style: TextStyle(
            fontSize: 13,
            fontWeight: AppFontWeight.semiBold,
            color: AppColor.deepBlue,
          ),
        ),
      ],
    );
  }

  Widget _shield() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(AppIcons.shield, color: AppColor.mintGreen, width: 16),
        Spacing.w8,
        Text(
          "Secured with 256-bit encryption",
          style: TextStyle(
            fontWeight: AppFontWeight.medium,
            fontSize: 12,
            color: AppColor.slate,
          ),
        ),
      ],
    );
  }
}
