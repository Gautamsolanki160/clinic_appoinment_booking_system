import 'package:clinic_aappoinment_booking_system/constants/app_routes.dart';
import 'package:clinic_aappoinment_booking_system/screen/otp_verification/otp_verificatiion_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../widgets/common_textfield.dart';

class OtpVerificationScreen extends GetView<OtpVerificationController> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('OTP Verification')),
      body: Padding(
        padding:  EdgeInsets.all(16.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Enter the OTP sent to your email  use for demo 123456'),
            SizedBox(height: 20.h),
            CommonTextField(
              controller: controller.otpController,
              label: 'OTP',
              keyboardType: TextInputType.number,
              maxLength: 6,
              prefixIcon: Icons.lock,
            ),
            SizedBox(height: 20.h),
            Obx(() => controller.logincontroller.isLoading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
              onPressed: () async {
                if (controller.otpController.text.length == 6) {
                  final verified = await controller.logincontroller.verifyOtp(controller.otpController.text);
                  if (verified) {
                    Get.toNamed(AppRoutes.homeScreen);
                  } else {
                    Get.snackbar('Error', 'Invalid OTP');
                  }
                } else {
                  Get.snackbar('Error', 'Please enter 6-digit OTP');
                }
              },
              child: Text('Verify OTP'),
            )),
          ],
        ),
      ),
    );
  }
}