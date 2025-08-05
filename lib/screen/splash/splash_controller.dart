import 'package:get/get.dart';
import 'dart:async';

import '../../constants/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Timer(Duration(seconds: 3), () {
        Get.offAllNamed(AppRoutes.loginScreen);
    });
  }
}
