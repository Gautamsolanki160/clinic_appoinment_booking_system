import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/appoinment_model.dart';

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback onCancel;

  const AppointmentCard({
    required this.appointment,
    required this.onCancel,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              appointment.doctorName,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(appointment.specialty),
            SizedBox(height: 10),
            Text('Patient: ${appointment.patientName}'),
            Text('Email: ${appointment.patientEmail}'),
            SizedBox(height: 10),
            Text('Date: ${DateFormat('MMM dd, yyyy').format(appointment.date)}'),
            Text('Time: ${appointment.timeSlot}'),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: onCancel,
                child: Text(
                  'Cancel',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}