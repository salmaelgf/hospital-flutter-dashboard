import 'package:flutter/material.dart';

/// Gestion de l'adaptabilité (mobile, tablette, desktop)
/// pour toute l'application MindMeter.
///
/// Utilisation :
/// Responsive(
///   mobile: MobileScreen(),
///   tablet: TabletScreen(),
///   desktop: DesktopScreen(),
/// )
class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const Responsive({
    Key? key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  }) : super(key: key);

  // Détection Mobile : largeur < 850 px
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 850;

  // Détection Tablette : largeur entre 850 px et 1100 px
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width < 1100 &&
      MediaQuery.of(context).size.width >= 850;

  // Détection Desktop : largeur >= 1100 px
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    // Desktop
    if (size.width >= 1100) {
      return desktop;
    }

    // Tablette (si un layout tablette existe)
    else if (size.width >= 850 && tablet != null) {
      return tablet!;
    }

    // Mobile (par défaut)
    else {
      return mobile;
    }
  }
}
