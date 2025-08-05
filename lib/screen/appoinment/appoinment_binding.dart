import 'package:clinic_aappoinment_booking_system/screen/appoinment/appoinment_controller.dart';
import 'package:get/get.dart';

class AppointmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=>AppointmentController());
  }
}
