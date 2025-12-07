import 'package:flutter/material.dart';
import '../../constants.dart';

class DoctorDashboard extends StatelessWidget {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    int crossAxisCount = width > 1200
        ? 3
        : width > 900
            ? 2
            : 1;

    return Scaffold(
      body: GridView.count(
        padding: const EdgeInsets.all(24),
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        children: [
          _doctorCard(
            context,
            title: "Mes Patients",
            subtitle: "Voir les informations détaillées",
            icon: Icons.people_alt_rounded,
            color: Colors.blue,
            onTap: () {
              Navigator.pushNamed(context, "/doctor-patients");
            },
          ),
          _doctorCard(
            context,
            title: "Profils psychométriques",
            subtitle: "Évaluations et scores des patients",
            icon: Icons.psychology_rounded,
            color: Colors.deepPurple,
            onTap: () {},
          ),
          _doctorCard(
            context,
            title: "Graphiques & Évolution",
            subtitle: "Visualiser la progression des patients",
            icon: Icons.show_chart,
            color: Colors.green,
            onTap: () {},
          ),
          _doctorCard(
            context,
            title: "Rendez-vous",
            subtitle: "Voir mes consultations programmées",
            icon: Icons.calendar_today,
            color: Colors.orange,
            onTap: () {
              Navigator.pushNamed(context, "/doctor-appointments");
            },
          ),

          // ------------------------------------------------------------
          // 🌟 NEW: PREDICT ADHERENCE CARD
          // ------------------------------------------------------------
          _doctorCard(
            context,
            title: "Prédire l’adhésion",
            subtitle: "Prédire le taux d'adhésion d’un patient",
            icon: Icons.analytics_outlined,
            color: Colors.teal,
            onTap: () {
              Navigator.pushNamed(context, "/doctor-predict-adherence");
            },
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // 🔥 CARD STYLE (même design que ton AdminDashboard)
  // ------------------------------------------------------------
  Widget _doctorCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 12,
              spreadRadius: 1,
              color: Colors.black.withOpacity(0.06),
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ICON IN CIRCLE
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withOpacity(0.12),
                ),
                child: Icon(icon, size: 40, color: color),
              ),
              const SizedBox(height: 25),

              // TITLE
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              // SUBTITLE
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade600,
                ),
              ),

              const Spacer(),

              // CTA BUTTON
              Row(
                children: [
                  Text(
                    "Accéder",
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, color: color, size: 20),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
