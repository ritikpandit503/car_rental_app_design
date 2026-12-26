import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:car_rental_app_design/Resources/app_images.dart';
import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:car_rental_app_design/Themes/app_font_weight.dart';
import 'package:car_rental_app_design/Themes/app_padding.dart';
import 'package:car_rental_app_design/Themes/app_spacing.dart';
import 'package:car_rental_app_design/Widgets/app_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CarGallery extends StatelessWidget {
  const CarGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.midnightInk,
      body: SafeArea(
        child: Padding(padding: AppPadding.screenPadding, child: Column(
          children: [
            _appBar(),
            Spacing.h16,
            Container(
              height: 260,
              width: 362,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),image: DecorationImage(image: AssetImage(AppImages.porschePanamera),fit: BoxFit.cover)),
            )
          ],
        )),
      ),
    );
  }
  Widget _appBar(){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppIconButton(icon: SvgPicture.asset(AppIcons.x,color: AppColor.white,),bgColor: AppColor.white.withOpacity(0.12),),

        Text("1 / 8",style: TextStyle(
          fontWeight: AppFontWeight.semiBold,
          color: AppColor.white,
          fontSize: 17,
        ),),

        AppIconButton(icon: SvgPicture.asset(AppIcons.share,color: AppColor.white,), bgColor: AppColor.white.withOpacity(0.12))
      ],
    );
  }
}
