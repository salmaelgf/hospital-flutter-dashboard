import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../services/api_service.dart';
import '../../widgets/radar_chart.dart';

class DoctorDashboardScreen extends StatefulWidget {
  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  List patients = [];
  Map selectedPatient = {};
  double prediction = 0;

  bool loadingPatients = true;
  bool loadingStats = false;

  @override
  void initState() {
    super.initState();
    loadPatients();
  }

  Future<void> loadPatients() async {
    patients = await ApiService.getPatients();
    setState(() => loadingPatients = false);
  }

  Future<void> loadPatientStats(int id) async {
    setState(() => loadingStats = true);

    final data = await ApiService.getPatientById(id);
    final pred = await ApiService.predictForPatient(id);

    setState(() {
      selectedPatient = data;
      prediction = pred;
      loadingStats = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f8fb),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: loadingPatients
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Dashboard Patient",
                    style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  buildPatientSelector(),
                  const SizedBox(height: 16),
                  if (loadingStats)
                    const Center(child: CircularProgressIndicator())
                  else if (selectedPatient.isNotEmpty)
                    Expanded(child: buildDashboard()),
                ],
              ),
      ),
    );
  }

  // --------------------- SELECTOR -------------------------
  Widget buildPatientSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _cardStyle(),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          hint: const Text("Sélectionner un patient"),
          value: selectedPatient.isEmpty ? null : selectedPatient["id"],
          items: patients
              .map((p) => DropdownMenuItem(
                    value: p["id"],
                    child: Text(p["fullName"]),
                  ))
              .toList(),
          onChanged: (value) {
            int id = value as int;
            loadPatientStats(id);
          },
        ),
      ),
    );
  }

  // --------------------- DASHBOARD -------------------------
  Widget buildDashboard() {
    return ListView(
      children: [
        buildKPIRow(),
        const SizedBox(height: 18),
        buildMoodCurve(),
        const SizedBox(height: 18),
        buildRadar(),
        const SizedBox(height: 18),
        buildActivityChart(),
        const SizedBox(height: 18),
        buildPredictionCard(),
        const SizedBox(height: 18),
        buildInsights(),
      ],
    );
  }

  // -------------------- KPI ROW ----------------------------
  Widget buildKPIRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        kpi("Humeur", selectedPatient["moodScore"], Colors.purple, Icons.emoji_emotions),
        kpi("Stress", selectedPatient["stressLevel"], Colors.red, Icons.bolt),
        kpi("Sommeil", selectedPatient["sleepQuality"], Colors.blue, Icons.nights_stay),
        kpi("Activité", selectedPatient["physicalActivity"], Colors.green, Icons.directions_run),
      ],
    );
  }

  Widget kpi(String title, int value, Color color, IconData icon) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(18),
      decoration: _glassCard(color),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 26),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 6),
          Text(
            "$value/10",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  // ------------------------ LINE CHART ----------------------------
  Widget buildMoodCurve() {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: LineChart(
        LineChartData(
          titlesData: FlTitlesData(show: false),
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.deepPurple,
              barWidth: 4,
              spots: [
                FlSpot(0, 3),
                FlSpot(1, 4),
                FlSpot(2, 6),
                FlSpot(3, 7),
                FlSpot(4, 6),
                FlSpot(5, 8),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------ RADAR ------------------------------
  Widget buildRadar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: RadarChartWidget(values: [
        selectedPatient["moodScore"],
        selectedPatient["sleepQuality"],
        selectedPatient["stressLevel"],
        selectedPatient["symptomSeverity"],
        selectedPatient["physicalActivity"],
      ]),
    );
  }

  // ------------------------ ACTIVITY BAR ----------------------
  Widget buildActivityChart() {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: BarChart(
        BarChartData(
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(show: false),
          barGroups: List.generate(
            7,
            (i) => BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                    toY: (3 + i).toDouble(),
                    color: Colors.blueAccent,
                    width: 18,
                    borderRadius: BorderRadius.circular(6))
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------ AI PREDICTION ---------------------
  Widget buildPredictionCard() {
    Color c = prediction > 70
        ? Colors.green
        : prediction > 50
            ? Colors.orange
            : Colors.red;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: Row(
        children: [
          Icon(Icons.analytics, color: c, size: 48),
          const SizedBox(width: 20),
          Text(
            "Adhésion prédite : ${prediction.toStringAsFixed(1)} %",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: c,
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------ INSIGHTS --------------------------
  Widget buildInsights() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardStyle(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Insights IA",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text("• Stress élevé détecté → risque de non-adhésion."),
          Text("• Sommeil faible → impact sur humeur."),
          Text("• Activité physique basse → recommander plan personnalisé."),
        ],
      ),
    );
  }

  // ------------------------ DESIGN HELPERS --------------------
  BoxDecoration _cardStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 4)),
      ],
    );
  }

  BoxDecoration _glassCard(Color color) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      gradient: LinearGradient(
        colors: [color.withOpacity(0.85), color.withOpacity(0.45)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      boxShadow: [
        BoxShadow(color: color.withOpacity(0.25), blurRadius: 14),
      ],
    );
  }
}
