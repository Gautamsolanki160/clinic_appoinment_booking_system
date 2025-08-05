import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPrefHelper {
  static const _key = 'appointments';

  static Future<void> saveAppointment(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> existing = prefs.getStringList(_key) ?? [];
    existing.add(jsonEncode(data));
    await prefs.setStringList(_key, existing);
  }

  static Future<List<Map<String, dynamic>>> getAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? data = prefs.getStringList(_key);
    if (data == null) return [];
    return data.map((e) => jsonDecode(e)).cast<Map<String, dynamic>>().toList();
  }
}
