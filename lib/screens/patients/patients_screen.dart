import 'package:flutter/material.dart';

class PatientsScreen extends StatelessWidget {
  const PatientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste des patients"),
      ),
      body: Center(
        child: Text(
          "Écran - Patients",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
