import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';

class DoctorAppointmentsScreen extends StatefulWidget {
  final int doctorId; // ID du docteur connecté

  DoctorAppointmentsScreen({required this.doctorId});

  @override
  State<DoctorAppointmentsScreen> createState() => _DoctorAppointmentsScreenState();
}

class _DoctorAppointmentsScreenState extends State<DoctorAppointmentsScreen> {
  List appointments = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    appointments = await ApiService.getAppointmentsByDoctor(widget.doctorId);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text("Mes Rendez-vous"),
        backgroundColor: primaryColor,
        centerTitle: true,
        elevation: 0,
      ),

      body: loading
          ? Center(child: CircularProgressIndicator(color: primaryColor))
          : appointments.isEmpty
              ? _emptyState()
              : _appointmentsList(),
    );
  }

  // 🔵 Message vide
  Widget _emptyState() => Center(
        child: Text(
          "Aucun rendez-vous pour le moment",
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey.shade600,
          ),
        ),
      );

  // 🔵 Liste des rendez-vous
  Widget _appointmentsList() {
    return ListView.builder(
      padding: EdgeInsets.all(20),
      itemCount: appointments.length,
      itemBuilder: (context, i) {
        final a = appointments[i];

        return Card(
          elevation: 4,
          margin: EdgeInsets.only(bottom: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                // PHOTO patient
                CircleAvatar(
                  radius: 30,
                  backgroundColor: primaryColor.withOpacity(0.2),
                  child: Icon(Icons.person, color: primaryColor, size: 35),
                ),
                SizedBox(width: 20),

                // INFOS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Patient : ${a["patientId"]}",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Date : ${a["date"]}",
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        "Heure : ${a["time"]}",
                        style: TextStyle(fontSize: 15),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Statut : ${a["status"]}",
                        style: TextStyle(
                          fontSize: 14,
                          color: a["status"] == "CONFIRMED"
                              ? Colors.green
                              : Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                // ACTION BUTTONS
                Column(
                  children: [
                    IconButton(
                      icon: Icon(Icons.check_circle, color: Colors.green, size: 30),
                      onPressed: () {
                        // TODO: Confirm appointment
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.cancel, color: Colors.red, size: 30),
                      onPressed: () {
                        // TODO: cancel appt
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
