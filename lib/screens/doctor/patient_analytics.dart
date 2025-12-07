import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import '../../widgets/radar_chart.dart';

class PatientAnalyticsScreen extends StatefulWidget {
  @override
  State<PatientAnalyticsScreen> createState() => _PatientAnalyticsScreenState();
}

class _PatientAnalyticsScreenState extends State<PatientAnalyticsScreen> {
  Map patient = {};
  double prediction = 0;
  bool loading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    int id = ModalRoute.of(context)!.settings.arguments as int;
    loadAnalytics(id);
  }

  Future<void> loadAnalytics(int id) async {
    final data = await ApiService.getPatientById(id);
    final pred = await ApiService.predictForPatient(id);

    setState(() {
      patient = data;
      prediction = pred;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(24),
              child: ListView(
                children: [
                  Text("Analyse IA — ${patient["fullName"]}",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),

                  // SUMMARY CARD
                  buildSummary(),

                  SizedBox(height: 20),

                  // RADAR CHART
                  RadarChartWidget(values: [
                    patient["moodScore"],
                    patient["sleepQuality"],
                    patient["stressLevel"],
                    patient["symptomSeverity"],
                    patient["physicalActivity"],
                  ]),

                  SizedBox(height: 20),

                  // ADHERENCE IA
                  buildPrediction(),

                  SizedBox(height: 20),

                  // ACTIONS
                  buildAIRecommendations(),
                ],
              ),
            ),
    );
  }

  Widget buildSummary() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Informations Patient",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text("Âge : ${patient["age"]}"),
          Text("Diagnostic : ${patient["diagnosis"]}"),
          Text("Durée traitement : ${patient["treatmentDuration"]} semaines"),
        ],
      ),
    );
  }

  Widget buildPrediction() {
    Color c = prediction > 70
        ? Colors.green
        : prediction > 50
            ? Colors.orange
            : Colors.red;

    return Container(
      padding: EdgeInsets.all(20),
      decoration: cardStyle(),
      child: Row(
        children: [
          Icon(Icons.favorite, size: 40, color: c),
          SizedBox(width: 20),
          Text(
            "Adhésion prédite : ${prediction.toStringAsFixed(1)} %",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: c),
          ),
        ],
      ),
    );
  }

  Widget buildAIRecommendations() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Recommandations IA", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),

          Text("• Ajuster la fréquence des séances si le stress est élevé."),
          Text("• Recommander mindfulness si le sommeil est faible."),
          Text("• Vérifier la progression cognitive si l’humeur est basse."),
        ],
      ),
    );
  }

  BoxDecoration cardStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: Offset(0, 4),
        )
      ],
    );
  }
}
