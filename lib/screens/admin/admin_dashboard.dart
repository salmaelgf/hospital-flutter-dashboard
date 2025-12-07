import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {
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
          title: "Créer un Docteur",
          subtitle: "Ajouter un nouveau professionnel de santé",
          icon: Icons.medical_services_rounded,
          color: Colors.teal,
          onTap: () => Navigator.pushNamed(context, "/add-doctor"),
        ),
        _card(
          context,
          title: "Créer un Patient",
          subtitle: "Ajouter un patient et ses informations",
          icon: Icons.person_add_alt_1,
          color: Colors.blue,
          onTap: () => Navigator.pushNamed(context, "/add-patient"),
        ),
        _card(
          context,
          title: "Liste des Docteurs",
          subtitle: "Gérer les comptes docteurs",
          icon: Icons.people_alt_rounded,
          color: Colors.deepPurple,
          onTap: () => Navigator.pushNamed(context, "/doctors-list"),
        ),
        _card(
          context,
          title: "Liste des Patients",
          subtitle: "Voir, filtrer et gérer les patients",
          icon: Icons.group_rounded,
          color: Colors.orange,
          onTap: () => Navigator.pushNamed(context, "/patients-list"),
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
              // ICON MODERNE EN CERCLE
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

              // BOUTON CTA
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
