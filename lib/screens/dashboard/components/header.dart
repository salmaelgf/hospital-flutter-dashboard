import 'package:flutter/material.dart' hide MenuController;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hospital_dashboard/controllers/AppMenuController.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';
import '../../../responsive.dart';

class Header extends StatelessWidget {
  const Header({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15.0),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        children: [
          // Bouton menu pour mobile / tablette
          if (!Responsive.isDesktop(context))
            IconButton(
              icon: Icon(Icons.menu),
              onPressed: context.read<AppMenuController>().controlMenu,
            ),

          // Barre de recherche (masquée sur mobile)
          if (!Responsive.isMobile(context))
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 20.0),
                child: SearchField(),
              ),
            ),

          Spacer(),

          // Profil + notifications
          ProfileCard(),
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: defaultPadding),
      child: Row(
        children: [
          // Icône notifications (nouveaux RDV, alertes patients à risque, etc.)
          Container(
            margin: EdgeInsets.only(right: 20.0),
            child: SvgPicture.asset(
              "assets/icons/bell.svg",
              color: primaryColor,
              height: !Responsive.isMobile(context) ? 22 : 18,
            ),
          ),

          // Icône messages (messages thérapeute–patient)
          Container(
            margin: EdgeInsets.only(right: 20.0),
            child: SvgPicture.asset(
              "assets/icons/msg.svg",
              color: primaryColor,
              height: !Responsive.isMobile(context) ? 22 : 18,
            ),
          ),

          // Avatar du thérapeute (ou admin)
          CircleAvatar(
  radius: !Responsive.isMobile(context) ? 22 : 20,
  backgroundColor: primaryColor.withOpacity(0.15),
  child: Icon(
    Icons.person,
    color: primaryColor,
    size: !Responsive.isMobile(context) ? 26 : 22,
  ),
),

        ],
      ),
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.0,
      padding: EdgeInsets.symmetric(horizontal: 10.0),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: Center(
        child: Row(
          children: [
            Icon(Icons.search, color: hintColor),

            // Zone de saisie de recherche
            Expanded(
              child: TextField(
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration.collapsed(
                  hintText:
                      "Rechercher un patient, un rendez-vous, un score...",
                  hintStyle: TextStyle(color: hintColor),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
