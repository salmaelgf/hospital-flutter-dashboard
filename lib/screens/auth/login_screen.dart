import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart'; // ⭐ AJOUT

import '../../constants.dart';
import '../main/main_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  bool _loading = false;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final response = await http.post(
      Uri.parse("http://localhost:8080/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": _username.text.trim(),
        "password": _password.text.trim(),
      }),
    );

    setState(() => _loading = false);

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      String role = data["role"];
      int id = data["id"]; // ⭐ Récupérer l'id envoyé par le backend

      // ⭐⭐⭐ ENREGISTRER L’ID DU COMPTE CONNECTÉ ⭐⭐⭐
      SharedPreferences prefs = await SharedPreferences.getInstance();

      if (role == "DOCTOR") {
        await prefs.setInt("doctorId", id); // ⭐
      } else if (role == "PATIENT") {
        await prefs.setInt("patientId", id); // ⭐
      }

      // Redirection
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => MainScreen(role: role),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Identifiants incorrects"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1), // fond pastel turquoise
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
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Icon(Icons.medical_services_rounded,
                          size: 70, color: const Color(0xFF0097A7)),
                      const SizedBox(height: 15),

                      Text(
                        "Connexion",
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF007C8A),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Accédez à votre espace thérapeutique",
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 35),

                      TextFormField(
                        controller: _username,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xFFE0F2F1),
                          prefixIcon: const Icon(Icons.person,
                              color: Color(0xFF007C8A)),
                          labelText: "Nom d’utilisateur",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (v) =>
                            v!.isEmpty ? "Champ obligatoire" : null,
                      ),

                      const SizedBox(height: 20),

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
                            v!.isEmpty ? "Champ obligatoire" : null,
                      ),

                      const SizedBox(height: 35),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: const Color(0xFF0097A7),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 3,
                          ),
                          onPressed: _loading ? null : _login,
                          child: _loading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text(
                                  "Se connecter",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const RegisterScreen()),
                          );
                        },
                        child: const Text(
                          "Créer un compte",
                          style: TextStyle(
                            color: Color(0xFF007C8A),
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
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
