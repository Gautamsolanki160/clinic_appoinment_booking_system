import 'package:get/get.dart';

import '../../model/doctor_model.dart';

class HomeController extends GetxController {
  final RxList<Doctor> doctors = <Doctor>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDoctors();
  }

  void loadDoctors() {
    // Static list of doctors for demo
    doctors.assignAll([
      Doctor(
        id: '1',
        name: 'Dr. Sarah Johnson',
        specialty: 'Cardiology',
        imageUrl: 'assets/images/doctor1.jpeg',
        availableSlots: ['9:00 AM', '11:00 AM', '2:00 PM'],
      ),
      Doctor(
        id: '2',
        name: 'Dr. Michael Chen',
        specialty: 'Neurology',
        imageUrl: 'assets/images/doctor2.jpeg',
        availableSlots: ['10:00 AM', '1:00 PM', '3:00 PM'],
      ),
      // Add more doctors...
    ]);
  }

  Doctor getDoctorById(String id) {
    return doctors.firstWhere((doctor) => doctor.id == id);
  }
}