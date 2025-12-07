import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';
import '../../responsive.dart';

class DoctorsListScreen extends StatefulWidget {
  @override
  State<DoctorsListScreen> createState() => _DoctorsListScreenState();
}

class _DoctorsListScreenState extends State<DoctorsListScreen> {
  List doctors = [];
  int page = 0;
  bool loading = true;

  String search = "";
  String specialtyFilter = "";

  final searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadDoctors();
  }

  Future<void> loadDoctors() async {
    setState(() => loading = true);
    final data = await ApiService.getDoctors(
      search: search,
      specialty: specialtyFilter,
      page: page,
    );
    doctors = data["content"];
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      // ---------------------------------------------------------
      // 🔵 Floating Add Button
      // ---------------------------------------------------------
      floatingActionButton: Tooltip(
        message: "Ajouter un docteur",
        child: FloatingActionButton(
          backgroundColor: primaryColor,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(Icons.add, color: Colors.white, size: 30),
          onPressed: () => showDoctorForm(context),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------------------------------------------------
            // 🔷 HEADER
            // ---------------------------------------------------------
            if (Responsive.isMobile(context))
              Column(
                children: [
                  headerText(),
                  SizedBox(height: 10),
                  searchField(),
                ],
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(flex: 3, child: headerText()),
                  Expanded(flex: 5, child: searchField()),
                ],
              ),

            SizedBox(height: 20),

            // ---------------------------------------------------------
            // 🔷 TABLE DOCTORS
            // ---------------------------------------------------------
            Expanded(
              child: loading
                  ? Center(child: CircularProgressIndicator())
                  : Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: secondaryColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: DataTable2(
                          columnSpacing: 20,
                          horizontalMargin: 12,
                          dataRowHeight: 65,
                          headingRowHeight: 55,
                          minWidth: 900,
                          headingRowColor:
                              MaterialStateProperty.all(primaryColor),
                          headingTextStyle: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          columns: [
                            DataColumn(label: Text("Docteur")),
                            DataColumn(label: Text("Spécialité")),
                            DataColumn(label: Text("Actions")),
                          ],
                          rows: List.generate(
                            doctors.length,
                            (index) => doctorRow(doctors[index], context),
                          ),
                        ),
                      ),
                    ),
            ),

            SizedBox(height: 10),

            // ---------------------------------------------------------
            // 🔷 PAGINATION
            // ---------------------------------------------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: page == 0
                      ? null
                      : () {
                          setState(() => page--);
                          loadDoctors();
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                  ),
                  child: Text("⟵ Précédent"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() => page++);
                    loadDoctors();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                  ),
                  child: Text("Suivant ⟶"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // 🔵 HEADER TEXT
  // ---------------------------------------------------------
  Widget headerText() => Text(
        "Liste des Docteurs",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w700,
          fontSize: 26,
        ),
      );

  // ---------------------------------------------------------
  // 🔍 Search & Filter
  // ---------------------------------------------------------
  Widget searchField() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: searchCtrl,
            decoration: InputDecoration(
              hintText: "Rechercher un docteur...",
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (v) {
              search = v;
              loadDoctors();
            },
          ),
        ),

        SizedBox(width: 10),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 5,
              )
            ],
          ),
          child: DropdownButton<String>(
            value: specialtyFilter.isEmpty ? null : specialtyFilter,
            hint: Text("Spécialité"),
            underline: SizedBox(),
            items: [
              "Cardiologue",
              "Dermatologue",
              "Psychologue",
              "Généraliste",
              "Pédiatre",
            ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) {
              specialtyFilter = v ?? "";
              loadDoctors();
            },
          ),
        )
      ],
    );
  }

  // ---------------------------------------------------------
  // 🔷 TABLE ROW
  // ---------------------------------------------------------
  DataRow doctorRow(dynamic d, BuildContext context) {
    return DataRow(
      cells: [
        DataCell(
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: primaryColor.withOpacity(0.2),
                child: Icon(Icons.person, color: primaryColor, size: 22),
              ),
              SizedBox(width: 12),
              Text(
                d["fullname"],
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
            ],
          ),
        ),
        DataCell(Text(d["specialty"], style: TextStyle(fontSize: 14))),
        DataCell(
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.edit, color: Colors.green, size: 22),
                tooltip: "Modifier",
                onPressed: () => showDoctorForm(context, doctor: d),
              ),
              IconButton(
                icon: Icon(Icons.delete, color: Colors.red, size: 22),
                tooltip: "Supprimer",
                onPressed: () async {
                  final ok = await ApiService.deleteDoctor(d["id"]);
                  if (ok) loadDoctors();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------
  // 🔵 MODAL : Add / Edit doctor
  // ---------------------------------------------------------
  void showDoctorForm(BuildContext context, {dynamic doctor}) {
  final fullnameCtrl = TextEditingController(text: doctor?["fullname"]);
  final usernameCtrl = TextEditingController(text: doctor?["username"]);
  final passwordCtrl = TextEditingController();
  String? specialty = doctor?["specialty"];

  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        insetPadding: EdgeInsets.all(40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8, // ✔ hauteur contrôlée
            maxWidth: 500,
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  doctor == null ? "Ajouter un Docteur" : "Modifier le Docteur",
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),

                SizedBox(height: 25),

                fieldBlock("Nom complet", fullnameCtrl),
                fieldBlock("Nom d'utilisateur", usernameCtrl),

                if (doctor == null) fieldBlock("Mot de passe", passwordCtrl),

                DropdownButtonFormField<String>(
                  value: specialty,
                  decoration: inputStyle("Spécialité"),
                  items: [
                    "Cardiologue",
                    "Dermatologue",
                    "Psychologue",
                    "Généraliste",
                    "Pédiatre",
                  ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => specialty = v,
                ),

                SizedBox(height: 25),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    minimumSize: Size(180, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () async {
                    if (doctor == null) {
                      await ApiService.addDoctor(
                        fullnameCtrl.text,
                        specialty!,
                        usernameCtrl.text,
                        passwordCtrl.text,
                      );
                    } else {
                      await ApiService.updateDoctor(
                        doctor["id"],
                        fullnameCtrl.text,
                        specialty!,
                      );
                    }

                    Navigator.pop(context);
                    loadDoctors();
                  },
                  child: Text(
                    doctor == null ? "Ajouter" : "Modifier",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}


  // ---------------------------------------------------------
  // 🔵 Field block
  // ---------------------------------------------------------
  Widget fieldBlock(String label, TextEditingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        TextField(
          controller: ctrl,
          decoration: InputDecoration(
            hintText: label,
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
        SizedBox(height: 18),
      ],
    );
  }

  // ---------------------------------------------------------
  // 🔵 Input Style
  // ---------------------------------------------------------
  InputDecoration inputStyle(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
    );
  }
}
