
import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/role_chip.dart';

class AppShell extends StatelessWidget {
  final List<Widget> pages;
  const AppShell({super.key, required this.pages});

  List<_Dest> _dests(UserRole r) {
    // Máximo 4 tabs por rol (intuitivo).
    switch (r) {
      case UserRole.client:
        return const [
          _Dest('Inventario', Icons.inventory_2_outlined, Icons.inventory_2, 0),
          _Dest('Mis préstamos', Icons.assignment_outlined, Icons.assignment, 1),
          _Dest('Alertas', Icons.notifications_outlined, Icons.notifications, 2),
          _Dest('Perfil', Icons.person_outline, Icons.person, 3),
        ];
      case UserRole.technician:
        return const [
          _Dest('Inventario', Icons.inventory_2_outlined, Icons.inventory_2, 0),
          _Dest('Operaciones', Icons.checklist_rtl_outlined, Icons.checklist_rtl, 4),
          _Dest('Mantenimiento', Icons.build_circle_outlined, Icons.build_circle, 5),
          _Dest('Perfil', Icons.person_outline, Icons.person, 3),
        ];
      case UserRole.admin:
        return const [
          _Dest('Inventario', Icons.inventory_2_outlined, Icons.inventory_2, 0),
          _Dest('Gestión', Icons.admin_panel_settings_outlined, Icons.admin_panel_settings, 6),
          _Dest('Reportes', Icons.stacked_bar_chart_outlined, Icons.stacked_bar_chart, 7),
          _Dest('Perfil', Icons.person_outline, Icons.person, 3),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserRole>(
      valueListenable: AppState.role,
      builder: (context, role, _) {
        final dests = _dests(role);

        return ValueListenableBuilder<int>(
          valueListenable: AppState.tabIndex,
          builder: (context, index, _) {
            final safeIndex = index.clamp(0, dests.length - 1);
            if (safeIndex != index) AppState.tabIndex.value = safeIndex;

            final page = pages[dests[safeIndex].pageIndex];

            return Scaffold(
              appBar: AppBar(
                title: Text(dests[safeIndex].label),
                actions: const [
                  RoleChip(),
                  SizedBox(width: 12),
                ],
              ),
              body: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: KeyedSubtree(
                  key: ValueKey('${role.name}-${dests[safeIndex].pageIndex}'),
                  child: page,
                ),
              ),
              bottomNavigationBar: NavigationBar(
                selectedIndex: safeIndex,
                onDestinationSelected: (i) => AppState.tabIndex.value = i,
                destinations: [
                  for (final d in dests)
                    NavigationDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: d.label,
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Dest {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final int pageIndex;
  const _Dest(this.label, this.icon, this.selectedIcon, this.pageIndex);
}
