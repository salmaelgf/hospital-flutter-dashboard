import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../constants.dart';

class SideMenu extends StatelessWidget {
  final String role;

  const SideMenu({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 4,
      child: Container(
        color: primaryColor,
        child: Column(
          children: [
            // --------------------------
            // 🔵 HEADER
            // --------------------------
            DrawerHeader(
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
              child: Container(
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                ),
                padding: const EdgeInsets.all(22),
                child: Row(
                  children: [
                    const Icon(Icons.account_circle,
                        size: 60, color: Colors.white),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "Espace $role",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --------------------------
            // 🔥 MENU ITEMS
            // --------------------------
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // ⭐ DASHBOARD selon rôle ⭐
                  _menuItem(
                    svg: "assets/icons/menu_dashbord.svg",
                    label: "Dashboard",
                    onTap: () {
  if (role == "ADMIN") {
    Navigator.pushReplacementNamed(context, "/main");
  } else if (role == "DOCTOR") {
    Navigator.pushReplacementNamed(context, "/doctor-kpi-dashboard");

  } else if (role == "PATIENT") {
    Navigator.pushReplacementNamed(context, "/patient-dashboard");
  }
},

                  ),

                  // ---------------------------------
                  // ADMIN ONLY
                  // ---------------------------------
                  if (role == "ADMIN") ...[
                    _menuItem(
                      svg: "assets/icons/add_user.svg",
                      label: "Créer Docteur",
                      onTap: () => Navigator.pushNamed(context, "/add-doctor"),
                    ),
                    _menuItem(
                      svg: "assets/icons/add_user2.svg",
                      label: "Créer Patient",
                      onTap: () => Navigator.pushNamed(context, "/add-patient"),
                    ),
                    _menuItem(
                      svg: "assets/icons/users.svg",
                      label: "Liste Docteurs",
                      onTap: () =>
                          Navigator.pushNamed(context, "/doctors-list"),
                    ),
                    _menuItem(
                      svg: "assets/icons/users.svg",
                      label: "Liste Patients",
                      onTap: () =>
                          Navigator.pushNamed(context, "/patients-list"),
                    ),
                  ],

                  // ---------------------------------
                  // DOCTOR ONLY
                  // ---------------------------------
                  if (role == "DOCTOR")
                    _menuItem(
                      svg: "assets/icons/users.svg",
                      label: "Mes Patients",
                      onTap: () =>
                          Navigator.pushNamed(context, "/doctor-patients"),
                    ),

                  // ---------------------------------
                  // PATIENT ONLY
                  // ---------------------------------
                  if (role == "PATIENT")
                    _menuItem(
                      svg: "assets/icons/heart.svg",
                      label: "Mes analyses",
                      onTap: () =>
                          Navigator.pushNamed(context, "/patient-analytics"),
                    ),

                  const Divider(color: Colors.white54),

                  // LOGOUT
                  _menuItem(
                    svg: "assets/icons/logout.svg",
                    label: "Déconnexion",
                    onTap: () => Navigator.pushReplacementNamed(
                        context, "/login"),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------
  // 🔥 ITEM DESIGN PREMIUM
  // ---------------------------------
  Widget _menuItem({
    required String svg,
    required String label,
    required Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.white24,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            SvgPicture.asset(
              svg,
              color: Colors.white,
              height: 20,
            ),
            const SizedBox(width: 18),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            )
          ],
        ),
      ),
    );
  }
}
