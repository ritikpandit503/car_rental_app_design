import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:car_rental_app_design/Widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelfieCheck extends StatelessWidget {
  const SelfieCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(padding: AppPadding.screenPadding,child: Column(
        children: [
               Row(
                 children: [
                   AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft), bgColor: AppColor.white),
                   Spacing.w95,
                   Text("Selfie check",style: TextStyle(
                     fontSize: 17,
                     fontWeight: AppFontWeight.semiBold,
                     color: AppColor.midnightInk,
                   ),)
                 ],
               ),
          Spacing.h16,
          Text("Step 2 of 3",style: TextStyle(
            fontWeight: AppFontWeight.semiBold,
            fontSize: 13,
            color: AppColor.driveBlue,
          ),),
          Spacing.h16,
          SvgPicture.asset(AppIcons.faceFrame),
          Spacing.h10,
            _heading(),
          Spacing.h10,
           _buttonRow(),
          Expanded(child: Container()),
        Row(
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(362, 56),
                backgroundColor: AppColor.driveBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              onPressed: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppIcons.camera,
                    color: AppColor.white,
                    width: 18,
                  ),
                  Spacing.w8,
                  Text(
                    "Take selfie",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: AppFontWeight.semiBold,
                      color: AppColor.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        ],
      ),)),
    );
  }
  Widget _heading(){
    return Column(
      children: [
        Text("Look straight ahead",style: TextStyle(
          fontSize: 28,
          fontWeight: AppFontWeight.bold,
          color: AppColor.midnightInk,
        ),),
        Spacing.h8,
        Text("Hold still while we match your face to your licence photo.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: AppFontWeight.regular,
            fontSize: 15,
            color: AppColor.slate,
          ),)
      ],
    );
  }
  Widget _buttonRow(){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 115,
          height: 32,

          decoration: BoxDecoration(borderRadius: BorderRadius.circular(999), color: AppColor.mintGreen.withOpacity(0.12),),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                SvgPicture.asset(AppIcons.check,color: AppColor.mintGreen,width: 14,),
                Spacing.w6,
                Text("Good lighting",style: TextStyle(
                    fontSize: 12,
                    color: AppColor.mintGreen,
                    fontWeight: AppFontWeight.semiBold
                ),)

              ],
            ),
          ),
        ),
        Spacing.w8,
        Container(
          width: 115,
          height: 32,

          decoration: BoxDecoration(borderRadius: BorderRadius.circular(999), color: AppColor.mintGreen.withOpacity(0.12),),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                SvgPicture.asset(AppIcons.check,color: AppColor.mintGreen,width: 14,),
                Spacing.w6,
                Text("Face centred",style: TextStyle(
                    fontSize: 12,
                    color: AppColor.mintGreen,
                    fontWeight: AppFontWeight.semiBold
                ),)

              ],
            ),
          ),
        ),
        Spacing.w8,
        Container(
          width: 115,
          height: 32,

          decoration: BoxDecoration(borderRadius: BorderRadius.circular(999), color: AppColor.cloudCanvas),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                SvgPicture.asset(AppIcons.clock,color: AppColor.slate,width: 14,),
                Spacing.w6,
                Text("No glasses",style: TextStyle(
                    fontSize: 12,
                    color: AppColor.slate,
                    fontWeight: AppFontWeight.semiBold
                ),)

              ],
            ),
          ),
        ),
      ],
    );
  }
}
