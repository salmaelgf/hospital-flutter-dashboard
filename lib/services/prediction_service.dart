// lib/services/prediction_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class PredictionService {
 static const String baseUrl = "http://localhost:8080/api/mindmeter/predict";


  Future<double> predictAdherence(Map<String, dynamic> data) async {
    final res = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );

    if (res.statusCode == 200) {
      final body = jsonDecode(res.body);
      return (body["adherence"] as num).toDouble();
    } else {
      throw Exception("Erreur prédiction: ${res.body}");
    }
  }
}
