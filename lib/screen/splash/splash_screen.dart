import 'package:clinic_aappoinment_booking_system/constants/app_colors.dart';
import 'package:clinic_aappoinment_booking_system/screen/splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.colorWhite,
      body: Center(
        child: Image.asset('assets/images/logo.png',height: 100.h,width: 100.w,),
      ),
    );
  }
}
