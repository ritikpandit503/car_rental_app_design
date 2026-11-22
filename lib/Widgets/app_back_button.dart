import 'package:car_rental_app_design/Resources/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
       decoration: BoxDecoration(
         color: Colors.white,
         shape: BoxShape.circle,
         boxShadow: [
           BoxShadow(color:Colors.black12,
           blurRadius: 10,
             offset: Offset(0, 2),
           ),
         ]
       ),
      child: IconButton(
          onPressed: () {

          }, icon: SvgPicture.asset(AppIcons.arrowLeft)),
    );
  }
}
