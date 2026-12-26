import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:flutter/material.dart';

class AppSmallButton extends StatelessWidget {
  final String text;
  final Color? textColor;
  final Size minimumSize;
  final Color? borderColor;
  final double borderRadius;
  final Color? bgColor;

  const AppSmallButton({
    super.key,
    required this.text,
    this.textColor,
    required this.minimumSize,
    this.borderColor,
    required this.borderRadius,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor ?? AppColor.driveBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        minimumSize: minimumSize,
        side: BorderSide(color: borderColor ?? Colors.transparent),
      ),
      onPressed: () {},
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: AppFontWeight.semiBold,
          color: textColor,
        ),
      ),
    );
  }
}
