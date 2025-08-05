import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../model/appoinment_model.dart';
import '../../model/user_model.dart';

class AppointmentController extends GetxController {
  final RxList<Appointment> appointments = <Appointment>[].obs;
  final Uuid uuid = Uuid();
  final Rx<User?> currentUser = Rx<User?>(null);

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? appointmentsJson = prefs.getStringList('appointments');

    if (appointmentsJson != null) {
      appointments.assignAll(
        appointmentsJson.map(
              (jsonString) => Appointment.fromMap(jsonDecode(jsonString)),
        ).toList(),
      );
    }
  }
  Future<void> addAppointment(Appointment appointment) async {
    final prefs = await SharedPreferences.getInstance();

    // Load existing list first
    final List<String>? stored = prefs.getStringList('appointments');
    final List<Appointment> existing = stored?.map((str) {
      final map = jsonDecode(str);
      return Appointment.fromMap(map);
    }).toList() ??
        [];

    existing.add(appointment); // Add new one

    // Save updated list
    await prefs.setStringList(
      'appointments',
      existing.map((app) => jsonEncode(app.toMap())).toList(),
    );

    appointments.assignAll(existing); // Update local list
    print('Total appointments: ${appointments.length}');
  }
  Future<void> saveAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'appointments',
      appointments.map((app) => jsonEncode(app.toMap())).toList(),
    );
    print(appointments.map((app) => jsonEncode(app.toMap())).toList());
  }





  Future<void> setUser(String name, String email) async {
    currentUser.value = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', name);
    await prefs.setString('userEmail', email);
  }
  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('userName');
    final email = prefs.getString('userEmail');

    if (name != null && email != null) {
      currentUser.value = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
      );
    }
  }


}
