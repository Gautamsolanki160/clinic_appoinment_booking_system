import 'package:clinic_aappoinment_booking_system/screen/otp_verification/otp_verificatiion_controller.dart';
import 'package:get/get.dart';

class OtpVerificationBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(OtpVerificationController());
  }

}