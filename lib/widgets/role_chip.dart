
import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models/models.dart';

class RoleChip extends StatelessWidget {
  const RoleChip({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserRole>(
      valueListenable: AppState.role,
      builder: (context, role, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.12),
          ),
          child: Text(
            _label(role),
            style: TextStyle(
              fontWeight: FontWeight.w900,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        );
      },
    );
  }

  static String _label(UserRole r) {
    switch (r) {
      case UserRole.client: return 'Cliente';
      case UserRole.technician: return 'Técnico';
      case UserRole.admin: return 'Admin';
    }
  }
}
