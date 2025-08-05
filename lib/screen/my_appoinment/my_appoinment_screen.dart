import 'package:clinic_aappoinment_booking_system/screen/my_appoinment/my_appoinment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/appoinment_card.dart';

class MyAppointmentsScreen extends GetView<MyAppointmentsController> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Appointments')),
      body: Obx(() => controller.appointments.isEmpty
          ? Center(child: Text('No appointments booked yet'))
          : ListView.builder(
        itemCount: controller.appointments.length,
        itemBuilder: (context, index) {
          final appointment = controller.appointments[index];
          return AppointmentCard(
            appointment: appointment,
            onCancel: () => controller.cancelAppointment(appointment.id),
          );
        },
      )),
    );
  }
}