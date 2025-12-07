import 'package:flutter/material.dart';
import 'package:hospital_dashboard/screens/dashboard/components/dead_patient.dart';
import 'package:hospital_dashboard/screens/dashboard/components/patients_details.dart';
import 'package:hospital_dashboard/screens/dashboard/components/recover_patient.dart';

import '../../constants.dart';
import '../../responsive.dart';
import 'components/header.dart';
import 'components/hospital_staff.dart';
import 'components/my_staff.dart';
import 'components/survey.dart';

// 👉 à créer : widget qui affiche les stats (total patients, adhérents, etc.)
// import 'components/dashboard_header_stats.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Header(),
            SizedBox(height: defaultPadding),

            // 🔹 Bandeau de stats globales (adhésion, nb patients, etc.)
            // DashboardHeaderStats(), // décommente quand tu crées ce widget

            SizedBox(height: defaultPadding),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔹 Tu peux renommer ce widget MyStaff -> MyPatientsSummary par ex.
                      MyStaff(),          // ex : “Vue globale des patients suivis”
                      SizedBox(height: defaultPadding),

                      // 🔹 Peut devenir : “Questionnaires psychométriques”, “Surveys cliniques”
                      HospitalSurvey(),
                      SizedBox(height: 20.0),

                      if (!Responsive.isMobile(context))
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🔹 Liste des patients (déjà adaptée pour venir du backend)
                            Expanded(
                              flex: 6,
                              child: PatientsDetails(),
                            ),
                            SizedBox(width: defaultPadding),

                            // 🔹 Graphiques : progression thérapeutique + niveau d’adhésion
                            Expanded(
                              flex: 4,
                              child: Column(
                                children: const [
                                  // RecoveryReports = progression / amélioration
                                  RecoveryReports(),
                                  SizedBox(height: 20.0),
                                  // DeathReports = tu peux le renommer en AdherenceReports
                                  DeathReports(),
                                ],
                              ),
                            ),
                          ],
                        ),

                      if (Responsive.isMobile(context)) ...[
                        PatientsDetails(),
                        const SizedBox(height: 10.0),
                        const RecoveryReports(),
                        const SizedBox(height: 10.0),
                        const DeathReports(),
                      ],

                      // 🔹 Ici tu peux afficher l’équipe thérapeutique, psychologues, etc.
                      HospitalStaff(),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
