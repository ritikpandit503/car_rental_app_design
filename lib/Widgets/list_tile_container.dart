import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ListTileContainer extends StatelessWidget {
  final Color bgColor;
  final String icon;
  final Color textColor;
  final Color iconColor;
  final String title;
  final String? subTitle;
  final Widget? trailing;

  const ListTileContainer({
    super.key,
    required this.bgColor,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subTitle,
    this.trailing,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: bgColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: SvgPicture.asset(icon, color: iconColor),
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: AppFontWeight.semiBold,
              color: textColor,
            ),
          ),
          subtitle: subTitle != null
              ? Text(
                  subTitle!,
                  style: TextStyle(
                    fontWeight: AppFontWeight.regular,
                    fontSize: 12,
                    color: AppColor.slate,
                  ),
                )
              : null,
          trailing: trailing,
        ),
      ],
    );
  }
}
