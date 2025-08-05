import 'package:clinic_aappoinment_booking_system/screen/appoinment/appoinment_controller.dart';
import 'package:get/get.dart';

import 'my_appoinment_controller.dart';

class MyAppointmentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=>MyAppointmentsController());
    Get.lazyPut(()=>AppointmentController());

  }
}
