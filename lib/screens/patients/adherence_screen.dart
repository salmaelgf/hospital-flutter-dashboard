import 'package:flutter/material.dart';

class AdherenceScreen extends StatelessWidget {
  const AdherenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Scores d’adhésion"),
      ),
      body: Center(
        child: Text(
          "Écran - Analytics d’adhésion",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
