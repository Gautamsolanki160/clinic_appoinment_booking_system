import 'package:clinic_aappoinment_booking_system/constants/app_routes.dart';
import 'package:clinic_aappoinment_booking_system/screen/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/doctor_card.dart';

class HomeScreen extends GetView<HomeController> {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Available Doctors'),
        actions: [
          IconButton(
            icon: Icon(Icons.calendar_today),
            onPressed: () => Get.toNamed(AppRoutes.myappoinmentsScreen),
          ),
        ],
        automaticallyImplyLeading: false,
      ),
      body: Obx(() => ListView.builder(
        itemCount: controller.doctors.length,
        itemBuilder: (context, index) {
          final doctor = controller.doctors[index];
          return DoctorCard(
            doctor: doctor,
            onTap: () => Get.toNamed(AppRoutes.appoinmentScreen, arguments: doctor.id),
          );
        },
      )),
    );
  }
}