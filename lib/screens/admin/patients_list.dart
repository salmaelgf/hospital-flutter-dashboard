import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';

class PatientsListScreen extends StatefulWidget {
  @override
  State<PatientsListScreen> createState() => _PatientsListScreenState();
}

class _PatientsListScreenState extends State<PatientsListScreen> {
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

      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: Icon(Icons.add, size: 30, color: Colors.white),
        onPressed: () {
          Navigator.pushNamed(context, "/add-patient")
              .then((_) => loadPatients());
        },
      ),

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
          "Liste des Patients",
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
              hintText: "Rechercher un patient...",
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
  // 🔵 TABLE + STYLE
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
          minWidth: 1100,
          columns: const [
            DataColumn(label: Text("Patient")),
            DataColumn(label: Text("Âge")),
            DataColumn(label: Text("Diagnostic")),
            DataColumn(label: Text("Humeur")),
            DataColumn(label: Text("Stress")),
            DataColumn(label: Text("Sommeil")),
            DataColumn(label: Text("Progression")),
          ],
          rows: List.generate(
            patients.length,
            (i) => buildRow(patients[i]),
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // 🔵 Single row with beautiful design
  // ----------------------------------------------------------
  DataRow buildRow(dynamic p) {
    if (search.isNotEmpty &&
        !(p["fullName"] ?? "").toLowerCase().contains(search)) {
      return DataRow(cells: []); // Skip row
    }

    return DataRow(
      cells: [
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

        // Progress bar
        DataCell(
          SizedBox(
            width: 110,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: (p["treatmentProgress"] ?? 0) / 100,
                backgroundColor: Colors.grey.shade200,
                color: primaryColor,
                minHeight: 8,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
