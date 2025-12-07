// lib/screens/predict_adherence_screen.dart
import 'package:flutter/material.dart';
import '../services/prediction_service.dart';

class PredictAdherenceScreen extends StatefulWidget {
  const PredictAdherenceScreen({super.key});

  @override
  State<PredictAdherenceScreen> createState() => _PredictAdherenceScreenState();
}

class _PredictAdherenceScreenState extends State<PredictAdherenceScreen> {
  final PredictionService _service = PredictionService();
  double? _result;
  bool _loading = false;
  String? _error;

  // Exemple de patient (tu pourras remplacer par ton vrai formulaire)
  Map<String, dynamic> _patientData = {
    "Age": 32,
    "Gender": "Female",
    "Diagnosis": "Major Depressive Disorder",
    "Symptom Severity (1-10)": 7,
    "Mood Score (1-10)": 5,
    "Sleep Quality (1-10)": 6,
    "Physical Activity (hrs/week)": 3,
    "Medication": "SSRIs",
    "Therapy Type": "Cognitive Behavioral Therapy",
    "Treatment Start Date": "2024-05-11",
    "Treatment Duration (weeks)": 12,
    "Stress Level (1-10)": 6,
    "Outcome": "Improved",
    "Treatment Progress (1-10)": 8,
    "AI-Detected Emotional State": "Neutral"
  };

  Future<void> _predict() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final value = await _service.predictAdherence(_patientData);
      setState(() {
        _result = value;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MindMeter – Adherence Prediction"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Prédiction d'adhésion au traitement",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loading ? null : _predict,
              child: _loading
                  ? const CircularProgressIndicator()
                  : const Text("Prédire"),
            ),
            const SizedBox(height: 24),
            if (_result != null)
              Text(
                "Adhésion prédite : ${_result!.toStringAsFixed(1)} %",
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                "Erreur : $_error",
                style: const TextStyle(color: Colors.red),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
