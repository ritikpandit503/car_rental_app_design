import 'package:car_rental_app_design/Screens/auth/allow_location.dart';
import 'package:car_rental_app_design/Screens/auth/forgot_password.dart';
import 'package:car_rental_app_design/Screens/auth/login_screen.dart';
import 'package:car_rental_app_design/Screens/auth/reset_password.dart';
import 'package:car_rental_app_design/Screens/auth/sign_up_screen.dart';
import 'package:car_rental_app_design/Screens/auth/splash_screen.dart';
import 'package:car_rental_app_design/Screens/auth/verify_otp_screen.dart';
import 'package:car_rental_app_design/Screens/car_details_and_booking/car_details.dart';
import 'package:car_rental_app_design/Screens/driver_setup_screens/add_payment.dart';
import 'package:car_rental_app_design/Screens/driver_setup_screens/scan_licence.dart';
import 'package:car_rental_app_design/Screens/driver_setup_screens/selfie_check.dart';
import 'package:car_rental_app_design/Screens/driver_setup_screens/setup_complete.dart';
import 'package:car_rental_app_design/Screens/driver_setup_screens/verify_identity.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/add_ons.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/car_gallery.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/category_sports.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/filters_sheet.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/home.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/host_profile.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/offers.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/pickup_return.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/protection_plan.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/search.dart';
import 'package:car_rental_app_design/Screens/explore_and_search/search_results.dart';
import 'package:car_rental_app_design/Screens/on_boarding_screen/on_boarding_1.dart';
import 'package:car_rental_app_design/Screens/on_boarding_screen/on_boarding_2.dart';
import 'package:car_rental_app_design/Screens/on_boarding_screen/on_boarding_3.dart';
import 'package:car_rental_app_design/Screens/payment_and_confirmation/booking_summary.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: const LoginScreen(),
      // home: const SignUpScreen(),
       //home: const VerifyOtpScreen(),
    // home: const OnBoarding1(),
      // home: const ForgotPassword(),
      //  home: const ResetPassword(),
      //home:  const AllowLocation(),
      // home: const SplashScreen(),
      //home: const AddPayment(),
      // home: const VerifyIdentity(),
      // home: const SetupComplete(),
      //home: const ScanLicence(),
      //home: const SelfieCheck(),
    //  home: const Home(),
     // home: const Search(),
    // home: const SearchResults(),
     // home: const FiltersSheet(),
      //home: const OnBoarding2(),
     // home: const OnBoarding3(),
    //  home: const CategorySports(),
     // home: const Offers(),
     // home: const CarDetails(),
     // home: const CarGallery(),
    //  home: const HostProfile(),
    //  home: const PickupReturn(),
     // home: const AddOns(),
      //home: const ProtectionPlan(),
      home: const BookingSummary(),
    );
  }
}
