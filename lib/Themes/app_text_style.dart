import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  AppTextStyle._();

  static TextStyle medium (){
    return GoogleFonts.geist(
      fontWeight: AppFontWeight.medium,
    );
  }
  static TextStyle semiBold (){
     return GoogleFonts.geist(
        fontWeight: AppFontWeight.semiBold,
     );
  }
   static TextStyle regular (){
    return GoogleFonts.geist(
      fontWeight: AppFontWeight.regular,
    );
   }

}