import 'package:clinic_aappoinment_booking_system/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../widgets/common_textfield.dart';
import 'login_controller.dart';

class LoginScreen extends GetView<LoginController> {

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding:  EdgeInsets.all(16.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonTextField(
              controller: controller.fullnamecontroller,
              label: 'Full Name',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.email,
            ),
            SizedBox(height: 30.h,),
            CommonTextField(
              controller: controller.emailController,
              label: 'Email',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.email,
            ),
            SizedBox(height: 20.h),
            Obx(() => controller.isLoading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
              onPressed: () async {
                if (controller.emailController.text.isEmail) {
                  await controller.sendOtp(controller.emailController.text);
                  Get.toNamed(AppRoutes.otpverificationScreen);
                } else {
                  Get.snackbar('Error', 'Please enter a valid email');
                }
              },
              child: Text('Send OTP'),
            )),

          ],
        ),
      ),
    );
  }
}