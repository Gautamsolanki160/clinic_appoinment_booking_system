import 'package:get/get.dart';
import '../screen/appoinment/appoinment_controller.dart';
import '../screen/home/home_controller.dart';
import '../screen/login/login_controller.dart';
import '../controller/user_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => AppointmentController());
    Get.lazyPut(() => UserController());
  }
}