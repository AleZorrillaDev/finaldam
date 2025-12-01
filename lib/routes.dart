
import 'package:flutter/material.dart';
import 'screens/equipment_detail_screen.dart';
import 'screens/reserve_screen.dart';
import 'screens/signature_screen.dart';

class AppRoutes {
  static const shell = '/';
  static const equipment = '/equipment';
  static const reserve = '/reserve';
  static const signature = '/signature';
}

Route<dynamic> onGenerateRoute(RouteSettings settings, Widget shell) {
  switch (settings.name) {
    case AppRoutes.shell:
      return MaterialPageRoute(builder: (_) => shell, settings: settings);
    case AppRoutes.equipment:
      return MaterialPageRoute(
        builder: (_) => EquipmentDetailScreen(args: settings.arguments),
        settings: settings,
      );
    case AppRoutes.reserve:
      return MaterialPageRoute(
        builder: (_) => ReserveScreen(args: settings.arguments),
        settings: settings,
      );
    case AppRoutes.signature:
      return MaterialPageRoute(
        builder: (_) => SignatureScreen(args: settings.arguments),
        settings: settings,
      );
    default:
      return MaterialPageRoute(builder: (_) => shell, settings: settings);
  }
}
