class Appointment {
  final String id;
  final String doctorId;
  final String doctorName;
  final String specialty;
  final String patientName;
  final String patientEmail;
  final String timeSlot;
  final DateTime date;

  Appointment({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    required this.patientName,
    required this.patientEmail,
    required this.timeSlot,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'specialty': specialty,
      'patientName': patientName,
      'patientEmail': patientEmail,
      'timeSlot': timeSlot,
      'date': date.toIso8601String(),
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'],
      doctorId: map['doctorId'],
      doctorName: map['doctorName'],
      specialty: map['specialty'],
      patientName: map['patientName'],
      patientEmail: map['patientEmail'],
      timeSlot: map['timeSlot'],
      date: DateTime.parse(map['date']),
    );
  }
}