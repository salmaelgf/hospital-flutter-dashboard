import 'package:flutter/material.dart';

class PatientDashboard extends StatelessWidget {
  const PatientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    int crossAxisCount = width > 1200
        ? 3
        : width > 900
            ? 2
            : 1;

    return GridView.count(
      padding: const EdgeInsets.all(24),
      crossAxisSpacing: 24,
      mainAxisSpacing: 24,
      crossAxisCount: crossAxisCount,
      children: [
        _card(
          context,
          title: "Mon Profil",
          subtitle: "Vos informations personnelles",
          icon: Icons.account_circle,
          color: Colors.blue,
          onTap: () {},
        ),
        _card(
          context,
          title: "Mon Score d’adhésion",
          subtitle: "Voir votre progression thérapeutique",
          icon: Icons.favorite,
          color: Colors.redAccent,
          onTap: () {},
        ),
        _card(
          context,
          title: "État émotionnel IA",
          subtitle: "Analyse intelligente de votre humeur",
          icon: Icons.auto_awesome,
          color: Colors.purple,
          onTap: () {},
        ),
        _card(
          context,
          title: "Rendez-vous",
          subtitle: "Prendre un rendez-vous avec un docteur",
          icon: Icons.calendar_today,
          color: Colors.green,
          onTap: () {
            Navigator.pushNamed(context, "/patient-doctors");
          },
        ),
      ],
    );
  }

  Widget _card(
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
              // ICONE
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withOpacity(0.12),
                ),
                child: Icon(icon, size: 40, color: color),
              ),

              const SizedBox(height: 25),

              // TITRE
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              // SOUS-TITRE
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade600,
                ),
              ),

              const Spacer(),

              // CTA → "Accéder"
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
