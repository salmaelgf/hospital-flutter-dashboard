import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';

class AddDoctorScreen extends StatefulWidget {
  @override
  State<AddDoctorScreen> createState() => _AddDoctorScreenState();
}

class _AddDoctorScreenState extends State<AddDoctorScreen> {
  final fullname = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();

  String? selectedSpecialty;

  bool loading = false;

  final List<String> specialties = [
    "Psychologue",
    "Psychiatre",
    "Coach Mental",
    "Thérapeute Cognitif",
    "Neurologue",
    "Médecin Généraliste",
  ];

  Future<void> submit() async {
    if (selectedSpecialty == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez choisir une spécialité ❗")),
      );
      return;
    }

    setState(() => loading = true);

    bool ok = await ApiService.addDoctor(
      fullname.text.trim(),
      selectedSpecialty!,
      username.text.trim(),
      password.text.trim(),
    );

    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok
            ? "Docteur créé avec succès 🎉"
            : "Erreur lors de la création ❌"),
        backgroundColor: ok ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("Créer un Docteur"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(25),
          child: Container(
            width: 500,
            padding: EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ajouter un nouveau docteur",
                  style: TextStyle(
                    fontSize: 22,
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 25),

                // 🔹 Nom complet
                TextField(
                  controller: fullname,
                  decoration: InputDecoration(
                    labelText: "Nom complet",
                    prefixIcon: Icon(Icons.badge, color: primaryColor),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // 🔹 Dropdown spécialité
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonFormField<String>(
                    value: selectedSpecialty,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      labelText: "Spécialité",
                      labelStyle: TextStyle(color: Colors.grey[700]),
                    ),
                    items: specialties
                        .map((spec) => DropdownMenuItem(
                              value: spec,
                              child: Row(
                                children: [
                                  Icon(Icons.health_and_safety,
                                      color: primaryColor),
                                  SizedBox(width: 12),
                                  Text(spec),
                                ],
                              ),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() => selectedSpecialty = value);
                    },
                  ),
                ),

                SizedBox(height: 20),

                // 🔹 Username
                TextField(
                  controller: username,
                  decoration: InputDecoration(
                    labelText: "Nom d'utilisateur",
                    prefixIcon: Icon(Icons.person, color: primaryColor),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // 🔹 Password
                TextField(
                  controller: password,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Mot de passe",
                    prefixIcon: Icon(Icons.lock, color: primaryColor),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 35),

                // 🔥 Bouton submit
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: loading ? null : submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: loading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Créer le Docteur",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
