import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  RxBool isLoggedIn = false.obs;
  RxBool isLoading = false.obs; // Added this line
  RxString verificationId = ''.obs;
  RxInt? resendToken;
  RxString otp = ''.obs;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullnamecontroller = TextEditingController();

  final TextEditingController otpController = TextEditingController();

  Future<void> sendOtp(String email) async {
    isLoading.value = true; // Set loading to true when sending OTP
    try {
      // In a real app, this would call an API to send OTP
      // For demo, we'll just simulate it
      await Future.delayed(Duration(seconds: 1));
      verificationId.value = '123456'; // Simulated OTP
    } finally {
      isLoading.value = false; // Set loading to false when done
    }
  }

  Future<bool> verifyOtp(String enteredOtp) async {
    isLoading.value = true; // Set loading to true when verifying
    try {
      if (enteredOtp == verificationId.value) {
        isLoggedIn.value = true;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        return true;
      }
      return false;
    } finally {
      isLoading.value = false; // Set loading to false when done
    }
  }

  Future<void> checkLoginStatus() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('isLoggedIn');
      isLoggedIn.value = false;
    } finally {
      isLoading.value = false;
    }
  }
}