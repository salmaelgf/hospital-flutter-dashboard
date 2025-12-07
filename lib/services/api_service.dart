import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = "http://localhost:8080";

  // ===========================================================
  // 🔵 DOCTOR PREMIUM AI ENDPOINTS (NEW)
  // ===========================================================

  // 1) Dashboard stats
  static Future<Map<String, dynamic>> getDoctorStats() async {
    final res = await http.get(Uri.parse("$baseUrl/api/doctor/stats"));
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Erreur récupération statistiques médecin");
    }
  }

  // 2) Get all patients (doctor view)
  static Future<List<dynamic>> getPatients() async {
  final res = await http.get(Uri.parse("$baseUrl/patients"));

  if (res.statusCode == 200) {
    return jsonDecode(res.body);
  } else {
    throw Exception("Erreur récupération patients");
  }
}


  // 3) Get patient full info (for analytics)
  static Future<Map<String, dynamic>> getPatientById(int id) async {
    final res = await http.get(Uri.parse("$baseUrl/api/doctor/patient/$id"));

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Erreur récupération données patient");
    }
  }

  // 4) Predict adherence for a patient
  static Future<double> predictForPatient(int id) async {
  final res = await http.get(Uri.parse("$baseUrl/api/doctor/predict/$id"));

  if (res.statusCode == 200) {
    final data = jsonDecode(res.body);
    return (data["adherence"] as num).toDouble();
  } else {
    throw Exception("Erreur prédiction IA");
  }
}


  // ===========================================================
  // 🔵 EXISTING DOCTORS ENDPOINT (keep it)
  // ===========================================================

  // GET paginated
  static Future<Map<String, dynamic>> getDoctors({
    String search = "",
    String specialty = "",
    int page = 0,
    int size = 6,
  }) async {
    final url = Uri.parse(
        "$baseUrl/doctors?search=$search&specialty=$specialty&page=$page&size=$size");

    final res = await http.get(url);

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Erreur récupération liste docteurs");
    }
  }

  // Simple doctor list
  static Future<List<dynamic>> getDoctorsList() async {
    final data = await getDoctors(page: 0, size: 50);
    return data["content"] ?? [];
  }

  // ADD doctor
  static Future<bool> addDoctor(
      String fullname, String specialty, String username, String password) async {
    final res = await http.post(
      Uri.parse("$baseUrl/doctors/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "fullname": fullname,
        "specialty": specialty,
        "username": username,
        "password": password,
      }),
    );

    return res.statusCode == 200 || res.statusCode == 201;
  }

  // UPDATE doctor
  static Future<bool> updateDoctor(int id, String fullname, String specialty) async {
    final res = await http.put(
      Uri.parse("$baseUrl/doctors/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "fullname": fullname,
        "specialty": specialty,
      }),
    );

    return res.statusCode == 200;
  }

  // DELETE doctor
  static Future<bool> deleteDoctor(int id) async {
    final res = await http.delete(Uri.parse("$baseUrl/doctors/$id"));
    return res.statusCode == 200 || res.statusCode == 204;
  }

  // ===========================================================
  // 🔵 EXISTING PATIENTS ENDPOINT (KEEP IT)
  // ===========================================================

  static Future<bool> addPatient(Map<String, dynamic> patientData) async {
    final res = await http.post(
      Uri.parse("$baseUrl/patients/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(patientData),
    );

    return res.statusCode == 200 || res.statusCode == 201;
  }

  // ===========================================================
  // 🔵 APPOINTMENTS
  // ===========================================================

  static Future<bool> bookAppointment({
    required int doctorId,
    required int patientId,
    required String date,
    required String time,
  }) async {
    final res = await http.post(
      Uri.parse("$baseUrl/appointments"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "doctorId": doctorId,
        "patientId": patientId,
        "date": date,
        "time": time,
      }),
    );

    return res.statusCode == 200 || res.statusCode == 201;
  }

  static Future<List> getAppointmentsByDoctor(int doctorId) async {
    final url = Uri.parse('$baseUrl/appointments/doctor/$doctorId');
    final res = await http.get(url);

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      return [];
    }
  }
}
