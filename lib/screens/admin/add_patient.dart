import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';

class AddPatientScreen extends StatefulWidget {
  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {
  // CONTROLLERS
  final fullName = TextEditingController();
  final age = TextEditingController();
  final gender = TextEditingController();
  final diagnosis = TextEditingController();
  final medication = TextEditingController();
  final therapyType = TextEditingController();
  final treatmentDuration = TextEditingController();

  double mood = 5;
  double stress = 5;
  double sleep = 5;
  double symptoms = 5;
  double physicalActivity = 5;
  double progress = 50;

  DateTime? startDate;
  bool loading = false;

  // ------------------------
  // SLIDER COMPONENT
  // ------------------------
  Widget slider(
      String label,
      double value,
      void Function(double) onChanged, {
        int max = 10,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label : ${value.toInt()}",
          style: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        Slider(
          value: value,
          min: 0,
          max: max.toDouble(),
          divisions: max,
          activeColor: primaryColor,
          onChanged: onChanged,
        ),
        SizedBox(height: 12),
      ],
    );
  }

  // ------------------------
  // SUBMIT
  // ------------------------
  Future<void> submit() async {
    if (age.text.isEmpty || gender.text.isEmpty || diagnosis.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez remplir tous les champs obligatoires")),
      );
      return;
    }

    final patient = {
      "fullName": fullName.text.trim(), 
      "age": int.parse(age.text),
      "gender": gender.text,
      "diagnosis": diagnosis.text,
      "symptomSeverity": symptoms.toInt(),
      "moodScore": mood.toInt(),
      "sleepQuality": sleep.toInt(),
      "physicalActivity": physicalActivity.toInt(),
      "medication": medication.text,
      "therapyType": therapyType.text,
      "treatmentStartDate": startDate?.toIso8601String() ?? "",
      "treatmentDuration": int.tryParse(treatmentDuration.text) ?? 0,
      "stressLevel": stress.toInt(),
      "outcome": "Unknown",
      "treatmentProgress": progress.toInt(),
      "aiEmotionalState": "",
      "adherence": "0%",
    };

    setState(() => loading = true);

    bool ok = await ApiService.addPatient(patient);

    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok ? "Patient ajouté 🎉" : "Erreur lors de l’ajout ❌"),
      backgroundColor: ok ? Colors.green : Colors.red,
    ));
  }

  // ------------------------
  // TEXT FIELD DESIGN
  // ------------------------
  Widget field(TextEditingController controller, String label,
      {IconData? icon, TextInputType type = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black87)),
        SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: type,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon, color: primaryColor) : null,
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }

  // -------------------------------------------------------
  //                BUILD UI  
  // -------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text("Ajouter un Patient"),
        backgroundColor: primaryColor,
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(25),
          child: Container(
            width: 900,   // Large formulaire
            padding: EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),

            child: isDesktop
                ? buildTwoColumns()   // 🖥️ Desktop = 2 colonnes
                : buildOneColumn(),   // 📱 Mobile = 1 colonne
          ),
        ),
      ),
    );
  }

  // -------------------------------------------------------
  //            ONE COLUMN (mobile)
  // -------------------------------------------------------
  Widget buildOneColumn() {
    return Column(
      children: [
        buildLeftColumn(),
        SizedBox(height: 20),
        buildRightColumn(),
        SizedBox(height: 30),
        buildSubmitButton(),
      ],
    );
  }

  // -------------------------------------------------------
  //            TWO COLUMNS (desktop)
  // -------------------------------------------------------
  Widget buildTwoColumns() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: buildLeftColumn()),
            SizedBox(width: 30),
            Expanded(child: buildRightColumn()),
          ],
        ),
        SizedBox(height: 30),
        buildSubmitButton(),
      ],
    );
  }

  // -------------------------------------------------------
  //               LEFT COLUMN (infos + sliders)
  // -------------------------------------------------------
  Widget buildLeftColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Informations personnelles",
            style: TextStyle(
                fontSize: 20,
                color: primaryColor,
                fontWeight: FontWeight.bold)),
        SizedBox(height: 20),

        field(fullName, "Nom complet du patient", icon: Icons.person),
        field(age, "Âge", icon: Icons.cake, type: TextInputType.number),
        field(gender, "Genre", icon: Icons.people),
        field(diagnosis, "Diagnostic", icon: Icons.medical_information),

        SizedBox(height: 20),
        Text("Scores psychométriques",
            style: TextStyle(
                fontSize: 18,
                color: primaryColor,
                fontWeight: FontWeight.bold)),
        SizedBox(height: 10),

        slider("Humeur", mood, (v) => setState(() => mood = v)),
        slider("Stress", stress, (v) => setState(() => stress = v)),
        slider("Sommeil", sleep, (v) => setState(() => sleep = v)),
        slider("Activité physique", physicalActivity,
            (v) => setState(() => physicalActivity = v)),
        slider("Sévérité des symptômes", symptoms,
            (v) => setState(() => symptoms = v)),
      ],
    );
  }

  // -------------------------------------------------------
  //               RIGHT COLUMN (traitement)
  // -------------------------------------------------------
  Widget buildRightColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Traitement & suivi",
            style: TextStyle(
                fontSize: 20,
                color: primaryColor,
                fontWeight: FontWeight.bold)),
        SizedBox(height: 20),

        field(medication, "Médication"),
        field(therapyType, "Type de thérapie"),
        field(treatmentDuration, "Durée du traitement (jours)",
            icon: Icons.timer, type: TextInputType.number),

        SizedBox(height: 15),
        Text(
          "Progression du traitement : ${progress.toInt()}%",
          style: TextStyle(
              fontWeight: FontWeight.bold, color: primaryColor, fontSize: 16),
        ),
        Slider(
          value: progress,
          min: 0,
          max: 100,
          divisions: 100,
          activeColor: primaryColor,
          onChanged: (v) => setState(() => progress = v),
        ),
      ],
    );
  }

  // -------------------------------------------------------
  //                SUBMIT BUTTON
  // -------------------------------------------------------
  Widget buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: loading ? null : submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
        child: loading
            ? CircularProgressIndicator(color: Colors.white)
            : Text(
          "Créer le Patient",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
