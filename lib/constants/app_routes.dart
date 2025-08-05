import 'package:clinic_aappoinment_booking_system/screen/appoinment/appoinment_binding.dart';
import 'package:clinic_aappoinment_booking_system/screen/appoinment/appoinment_screen.dart';
import 'package:clinic_aappoinment_booking_system/screen/home/home_binding.dart';
import 'package:clinic_aappoinment_booking_system/screen/home/home_screen.dart';
import 'package:clinic_aappoinment_booking_system/screen/login/login_binding.dart';
import 'package:clinic_aappoinment_booking_system/screen/login/login_screen.dart';
import 'package:clinic_aappoinment_booking_system/screen/my_appoinment/my_appoinment_binding.dart';
import 'package:clinic_aappoinment_booking_system/screen/my_appoinment/my_appoinment_screen.dart';
import 'package:clinic_aappoinment_booking_system/screen/otp_verification/otp_verification_binding.dart';
import 'package:clinic_aappoinment_booking_system/screen/otp_verification/otp_verification_screen.dart';
import 'package:clinic_aappoinment_booking_system/screen/splash/splash_binding.dart';
import 'package:clinic_aappoinment_booking_system/screen/splash/splash_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../screen/splash/splash_screen.dart';

class AppRoutes {
  static const initial = '/splash_screen';
  static const loginScreen = '/login_screen';
  static const otpverificationScreen = '/otpverification_screen';
  static const homeScreen = '/home_screen';
  static const appoinmentScreen = '/appoinment_screen';
  static const myappoinmentsScreen = '/myappoinments_screen';

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.initial,
      page: () => SplashScreen(),
      binding: SplashBinding(),
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: AppRoutes.loginScreen,
      page: () => LoginScreen(),
      binding: LoginBinding(),
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: AppRoutes.otpverificationScreen,
      page: () => OtpVerificationScreen(),
      binding: OtpVerificationBinding(),
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: AppRoutes.homeScreen,
      page: () => HomeScreen(),
      binding: HomeBiding(),
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: AppRoutes.appoinmentScreen,
      page: () => AppointmentScreen(),
      binding: AppointmentBinding(),
      transitionDuration: const Duration(milliseconds: 100),
    ),
    GetPage(
      name: AppRoutes.myappoinmentsScreen,
      page: () => MyAppointmentsScreen(),
      binding: MyAppointmentsBinding(),
      transitionDuration: const Duration(milliseconds: 100),
    ),
  ];
}
