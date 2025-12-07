import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/AppMenuController.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/main/main_screen.dart';

// Admin pages
import 'screens/admin/add_doctor.dart';
import 'screens/admin/add_patient.dart';
import 'screens/admin/doctors_list.dart';
import 'screens/admin/patients_list.dart';
import 'screens/patient/patient_dashboard.dart';
import 'screens/patient/patient_doctors_screen.dart';
import 'screens/patient/book_appointment_screen.dart';
import 'screens/doctor/doctor_appointments_screen.dart';
import 'screens/predict_adherence_screen.dart';
import 'screens/doctor/doctor_dashboard.dart';
import 'screens/doctor/patient_analytics.dart';
import 'screens/doctor/doctor_home.dart';





void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppMenuController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: "/login",
        routes: {
          "/login": (context) => LoginScreen(),
          "/register": (context) => RegisterScreen(),

          // Redirection vers la structure principale
          "/main": (context) => MainScreen(role: "ADMIN"),

          // Admin pages
          "/add-doctor": (context) => AddDoctorScreen(),
          "/add-patient": (context) => AddPatientScreen(),
          "/doctors-list": (context) => DoctorsListScreen(),
          "/patients-list": (context) => PatientsListScreen(),

          // ⭐ PATIENT ROUTES (MISSING BEFORE)
    "/patient-dashboard": (context) => PatientDashboard(),
    "/patient-doctors": (context) => PatientDoctorsScreen(),
    "/doctor-appointments": (context) =>
    DoctorAppointmentsScreen(doctorId: 1), // ID du docteur connecté
    
"/doctor-predict-adherence": (context) => const PredictAdherenceScreen(),
"/doctor-home": (context) => DoctorDashboard(),
"/doctor-kpi-dashboard": (context) => DoctorDashboardScreen(),
 

"/doctor-patients": (context) => PatientsListScreen(),
"/patient-analytics": (context) => PatientAnalyticsScreen(),


        },
      ),
    );
  }
}
