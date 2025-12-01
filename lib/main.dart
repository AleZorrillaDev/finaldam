
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'routes.dart';
import 'widgets/app_shell.dart';

// Shared
import 'screens/inventory_screen.dart';
import 'screens/profile_screen.dart';

// Client tabs
import 'screens/my_loans_screen.dart';
import 'screens/alerts_screen.dart';

// Technician tabs
import 'screens/operations_screen.dart';
import 'screens/maintenance_screen.dart';

// Admin tabs
import 'screens/admin_hub_screen.dart';
import 'screens/reports_screen.dart';

void main() => runApp(const LoanMediaApp());

class LoanMediaApp extends StatelessWidget {
  const LoanMediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final shell = AppShell(
      pages: const [
        InventoryScreen(),   // 0
        MyLoansScreen(),     // 1
        AlertsScreen(),      // 2
        ProfileScreen(),     // 3
        OperationsScreen(),  // 4
        MaintenanceScreen(), // 5
        AdminHubScreen(),    // 6
        ReportsScreen(),     // 7
      ],
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LoanMedia',
      theme: AppTheme.light,
      themeMode: ThemeMode.light, // SOLO CLARO
      onGenerateRoute: (settings) => onGenerateRoute(settings, shell),
    );
  }
}
