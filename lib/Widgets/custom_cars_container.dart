import 'package:car_rental_app_design/Themes/app_color.dart';
import 'package:flutter/cupertino.dart';

class CustomCarsContainer extends StatelessWidget {
  const CustomCarsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 171,
      height: 201,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
            color: AppColor.white,
            boxShadow: [
          BoxShadow(
            color: AppColor.midnightInk.withOpacity(0.06),
            blurRadius: 20,
            offset: Offset(0, 4)
          )
        ]),
    );
  }
}
