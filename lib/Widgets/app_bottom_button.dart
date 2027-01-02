import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:flutter/material.dart';

class AppBottomButton extends StatelessWidget {
  final String days;
  final String price;
  final String buttonText;
  final Size buttonSize;
  const AppBottomButton({
    super.key,
    required this.days,
    required this.price,
    required this.buttonText,
    required this.buttonSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      width: 402,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.08),
            offset: Offset(0, -4),
            blurRadius: 20,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    days,
                    style: TextStyle(
                      fontWeight: AppFontWeight.medium,
                      color: AppColor.slate,
                      fontSize: 12,
                    ),
                  ),
                  Spacing.h2,
                  Text(
                    price,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: AppFontWeight.bold,
                      color: AppColor.midnightInk,
                    ),
                  ),
                ],
              ),
              Spacing.w20,
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    minimumSize: buttonSize,
                    backgroundColor: AppColor.driveBlue,
                    foregroundColor: AppColor.white,
                  ),
                  onPressed: () {},
                  child: Text(
                    buttonText,
                    style: TextStyle(
                      fontWeight: AppFontWeight.semiBold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
