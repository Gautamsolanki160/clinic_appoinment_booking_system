import 'package:clinic_aappoinment_booking_system/screen/home/home_controller.dart';
import 'package:get/get.dart';

class HomeBiding  extends  Bindings{
  @override
  void dependencies() {
    Get.put(HomeController());
  }

}