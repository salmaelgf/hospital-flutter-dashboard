import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/AppMenuController.dart';
import '../admin/admin_dashboard.dart' as AdminUI;
import '../doctor/doctor_dashboard.dart';
import '../patient/patient_dashboard.dart';
import 'side_menu.dart';
import '../../responsive.dart';
import '../dashboard/components/header.dart'; // 🔥 TON HEADER

class MainScreen extends StatelessWidget {
  final String role;

  const MainScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final appMenu = context.read<AppMenuController>();

    return Scaffold(
      key: appMenu.scaffoldKey,

      // Drawer mobile
      drawer: Responsive.isMobile(context) ? SideMenu(role: role) : null,

      body: SafeArea(
        child: Row(
          children: [
            // ---- SIDEBAR DESKTOP ----
            if (Responsive.isDesktop(context))
              SizedBox(
                width: 250,
                child: SideMenu(role: role),
              ),

            // ---- CONTENU PRINCIPAL ----
            Expanded(
              child: Column(
                children: [
                  // 🔵 TON HEADER MODERNE ICI
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: const Header(),   // 🔥 Ton header
                  ),

                  // ---- DASHBOARD ----
                  Expanded(
                    child: Container(
                      color: const Color(0xFFF4F5FA),
                      padding: const EdgeInsets.all(20),
                      child: _getDashboardByRole(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Sélection du dashboard
  Widget _getDashboardByRole() {
    switch (role) {
      case "ADMIN":
        return AdminUI.AdminDashboard();
      case "DOCTOR":
        return const DoctorDashboard();
      case "PATIENT":
        return const PatientDashboard();
      default:
        return const Center(child: Text("Rôle inconnu"));
    }
  }
}
