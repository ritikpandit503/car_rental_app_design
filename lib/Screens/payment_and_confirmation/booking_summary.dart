import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BookingSummary extends StatelessWidget {
  const BookingSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         body: SafeArea(child: Padding(padding: AppPadding.screenPadding,child: Column(children: [
             Row(
               children: [
                 AppIconButton(icon: SvgPicture.asset(AppIcons.arrowLeft),
                     bgColor: AppColor.white),
                 Spacing.w95,
                 Text("Review booking",style: TextStyle(
                   fontWeight: AppFontWeight.semiBold,
                   fontSize: 17,
                   color: AppColor.midnightInk,
                 ),)
               ],
             ),
           Spacing.h16,
           Container(
             width: 362,
             height: 100,
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(20),color: AppColor.white,boxShadow: [
                 BoxShadow(
                   color: AppColor.midnightInk.withOpacity(0.07),
                   blurRadius: 20,
                   offset: Offset(0, 4)
                 )
             ]
             ),
             child: Padding(
               padding: const EdgeInsets.symmetric(
                 horizontal: 13,
                 vertical: 10,
               ),
               child: Row(
                 children: [
                Container(
                  height: 76,
                  width: 96,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),image: DecorationImage(image: AssetImage(AppImages.bmw4))),
                  
                ),
                   Spacing.w6,

                   Column(
                     children: [
                       Text("BMW 4 Series Coupé",style: TextStyle(
                         fontSize: 16,
                         fontWeight: AppFontWeight.bold,
                         color: AppColor.midnightInk
                       ),),
                       Text("M Sport · Auto · Petrol",style: TextStyle(
                         fontWeight: AppFontWeight.regular,
                         fontSize: 12,
                         color: AppColor.slate,
                       ),),
                     ],
                   )
                 ],
               ),
             ),
           )
         ],),)),
    );
  }
}

