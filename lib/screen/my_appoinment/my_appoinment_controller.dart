import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../model/appoinment_model.dart';

class MyAppointmentsController extends GetxController {
  final RxList<Appointment> appointments = <Appointment>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadAppointments();
  }

  /// Save appointments to SharedPreferences
  Future<void> saveAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> encoded =
    appointments.map((app) => jsonEncode(app.toMap())).toList();
    await prefs.setStringList('appointments', encoded);
    print("Appointments saved: $encoded");
  }
  /// Load appointments from SharedPreferences
  Future<void> loadAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? stored = prefs.getStringList('appointments');
    if (stored != null) {
      final List<Appointment> loaded = stored.map((str) {
        final map = jsonDecode(str);
        return Appointment.fromMap(map);
      }).toList();
      appointments.assignAll(loaded);
      print("Appointments loaded: $loaded");
    }
  }
  Future<void> cancelAppointment(String id) async {
    appointments.removeWhere((app) => app.id == id);
    await saveAppointments();
  }
}
