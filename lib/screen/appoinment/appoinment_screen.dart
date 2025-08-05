import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../widgets/common_textfield.dart';
import '../home/home_controller.dart';
import 'appoinment_controller.dart';
import '../../model/appoinment_model.dart';
import '../../model/doctor_model.dart';

class AppointmentScreen extends GetView<AppointmentController> {
  final HomeController homeController = Get.find();
  final AppointmentController appointmentController = Get.find();

  final RxString selectedTimeSlot = ''.obs;
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);

  @override
  Widget build(BuildContext context) {
    final String doctorId = Get.arguments;
    final Doctor doctor = homeController.getDoctorById(doctorId);

    return Scaffold(
      appBar: AppBar(title: Text('Book Appointment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                doctor.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                doctor.specialty,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(height: 20),
              Text(
                'Select Date',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Obx(
                () => ElevatedButton(
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(Duration(days: 30)),
                    );
                    if (picked != null) {
                      selectedDate.value = picked;
                    }
                  },
                  child: Text(
                    selectedDate.value == null
                        ? 'Select Date'
                        : DateFormat(
                          'MMM dd, yyyy',
                        ).format(selectedDate.value!),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Available Time Slots',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children:
                    doctor.availableSlots.map((slot) {
                      return Obx(
                        () => ChoiceChip(
                          label: Text(slot),
                          selected: selectedTimeSlot.value == slot,
                          onSelected: (selected) {
                            selectedTimeSlot.value = selected ? slot : '';
                          },
                        ),
                      );
                    }).toList(),
              ),
              SizedBox(height: 20),
              CommonTextField(
                controller: controller.nameController,
                label: 'Full Name',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email,
              ),
              SizedBox(height: 30.h),
              CommonTextField(
                controller: controller.emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (selectedDate.value == null) {
                    Get.snackbar('Error', 'Please select a date');
                    return;
                  }
                  if (selectedTimeSlot.value.isEmpty) {
                    Get.snackbar('Error', 'Please select a time slot');
                    return;
                  }
                  if (controller.nameController.text.isEmpty) {
                    Get.snackbar('Error', 'Please enter your name');
                    return;
                  }
                  if (!controller.emailController.text.isEmail) {
                    Get.snackbar('Error', 'Please enter a valid email');
                    return;
                  }

                  final appointment = Appointment(
                    id: appointmentController.uuid.v4(),
                    doctorId: doctor.id,
                    doctorName: doctor.name,
                    specialty: doctor.specialty,
                    patientName: controller.nameController.text,
                    patientEmail: controller.emailController.text,
                    timeSlot: selectedTimeSlot.value,
                    date: selectedDate.value!,
                  );

                  appointmentController.addAppointment(appointment);
                  controller.setUser(
                    controller.nameController.text,
                    controller.emailController.text,
                  );

                  Get.back();
                  Get.snackbar(
                    'Success',
                    'Appointment booked successfully',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                child: Text('Book Appointment'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
