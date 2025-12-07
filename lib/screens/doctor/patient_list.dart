import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';

class DoctorPatientsListScreen extends StatefulWidget {
  @override
  State<DoctorPatientsListScreen> createState() => _DoctorPatientsListScreenState();
}

class _DoctorPatientsListScreenState extends State<DoctorPatientsListScreen> {
  List patients = [];
  bool loading = true;
  String search = "";
  final searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadPatients();
  }

  Future<void> loadPatients() async {
    setState(() => loading = true);
    patients = await ApiService.getPatients();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Padding(
        padding: EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildHeader(),
            SizedBox(height: 20),
            buildTable(),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // 🔵 HEADER STYLE
  // ----------------------------------------------------------
  Widget buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Mes Patients",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        // Search bar
        Container(
          width: 320,
          child: TextField(
            controller: searchCtrl,
            decoration: InputDecoration(
              hintText: "Rechercher...",
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (v) {
              search = v.toLowerCase();
              setState(() {});
            },
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // 🔵 TABLE
  // ----------------------------------------------------------
  Widget buildTable() {
    if (loading) {
      return Expanded(child: Center(child: CircularProgressIndicator()));
    }

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: DataTable2(
          columnSpacing: 20,
          horizontalMargin: 16,
          headingRowColor:
              MaterialStateProperty.all(primaryColor.withOpacity(0.90)),
          headingTextStyle: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
          minWidth: 1200,
          columns: const [
            DataColumn(label: Text("Patient")),
            DataColumn(label: Text("Âge")),
            DataColumn(label: Text("Diagnostic")),
            DataColumn(label: Text("Humeur")),
            DataColumn(label: Text("Stress")),
            DataColumn(label: Text("Sommeil")),
            DataColumn(label: Text("Risque")),
            DataColumn(label: Text("Action")),
          ],
          rows: patients
              .where((p) => search.isEmpty ||
                  (p["fullName"] ?? "").toLowerCase().contains(search))
              .map((p) => buildRow(p))
              .toList(),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // 🔵 SINGLE ROW
  // ----------------------------------------------------------
  DataRow buildRow(dynamic p) {
    return DataRow(
      cells: [
        // Patient name + avatar
        DataCell(
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: primaryColor.withOpacity(0.20),
                child: Icon(Icons.person, color: primaryColor, size: 26),
              ),
              SizedBox(width: 12),
              Text(
                p["fullName"] ?? "Sans nom",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),

        DataCell(Text("${p["age"] ?? "-"}")),
        DataCell(Text(p["diagnosis"] ?? "-")),
        DataCell(Text("${p["moodScore"]} / 10")),
        DataCell(Text("${p["stressLevel"]} / 10")),
        DataCell(Text("${p["sleepQuality"]} / 10")),

        // RISK BADGE
        DataCell(buildRiskBadge(p["risk"])),

        // ACTION: ANALYZE
        DataCell(
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, "/patient-analytics", arguments: p["id"]);
            },
            icon: Icon(Icons.analytics_outlined, size: 20),
            label: Text("Analyser"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // 🔵 RISK BADGE
  // ----------------------------------------------------------
  Widget buildRiskBadge(String? risk) {
    Color c;
    Color bg;

    switch (risk) {
      case "High":
        c = Colors.red;
        bg = Colors.red.withOpacity(0.12);
        break;
      case "Medium":
        c = Colors.orange;
        bg = Colors.orange.withOpacity(0.12);
        break;
      default:
        c = Colors.green;
        bg = Colors.green.withOpacity(0.12);
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        risk ?? "Unknown",
        style: TextStyle(
          color: c,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
