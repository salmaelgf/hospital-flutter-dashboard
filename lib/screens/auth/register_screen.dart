import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();
  String _role = "PATIENT";

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final response = await http.post(
      Uri.parse("http://localhost:8080/auth/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": _username.text.trim(),
        "password": _password.text.trim(),
        "role": _role,
      }),
    );

    if (response.statusCode == 200) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1), // Fond pastel turquoise

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: 420,
            child: Card(
              elevation: 10,
              shadowColor: Colors.teal.shade200,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 40,
                ),

                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // 🟦 Icône
                      Icon(Icons.person_add_alt_1,
                          size: 70, color: const Color(0xFF0097A7)),
                      const SizedBox(height: 15),

                      // 🔵 Titre
                      Text(
                        "Créer un compte",
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF007C8A),
                        ),
                      ),
                      const SizedBox(height: 8),

                      Text(
                        "Créez un nouvel accès à la plateforme",
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 35),

                      // 🟩 Champ username
                      TextFormField(
                        controller: _username,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFFE0F2F1),
                          prefixIcon:
                              const Icon(Icons.person, color: Color(0xFF007C8A)),
                          labelText: "Nom d'utilisateur",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (v) =>
                            v!.isEmpty ? "Champ obligatoire" : null,
                      ),
                      const SizedBox(height: 20),

                      // 🟩 Champ password
                      TextFormField(
                        controller: _password,
                        obscureText: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFFE0F2F1),
                          prefixIcon:
                              const Icon(Icons.lock, color: Color(0xFF007C8A)),
                          labelText: "Mot de passe",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (v) =>
                            v!.length < 4 ? "Minimum 4 caractères" : null,
                      ),
                      const SizedBox(height: 20),

                      // 🟩 DropDown rôle
                      DropdownButtonFormField<String>(
                        value: _role,
                        items: const [
                          DropdownMenuItem(
                              value: "ADMIN", child: Text("Admin")),
                          DropdownMenuItem(
                              value: "DOCTOR", child: Text("Docteur")),
                          DropdownMenuItem(
                              value: "PATIENT", child: Text("Patient")),
                        ],
                        onChanged: (v) => setState(() => _role = v!),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFFE0F2F1),
                          prefixIcon: const Icon(Icons.badge,
                              color: Color(0xFF007C8A)),
                          labelText: "Rôle",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),

                      const SizedBox(height: 35),

                      // 🟦 Bouton Register
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0097A7),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: _register,
                          child: const Text(
                            "S’inscrire",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // 🔗 Retour Login
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Retour à la connexion",
                          style: TextStyle(
                            color: Color(0xFF007C8A),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
