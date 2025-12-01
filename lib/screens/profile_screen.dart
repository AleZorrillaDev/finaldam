
import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../theme/app_theme.dart';
import '../app_state.dart';
import '../models/models.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const SectionHeader(
          title: 'Perfil',
          subtitle: 'Demo: cambia rol (en producción viene del Auth).',
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: s.secondary.withOpacity(0.14),
                  ),
                  child: Icon(Icons.person, color: s.secondary, size: 30),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Usuario Interno', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('loanmedia@empresa.com', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Rol', style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                ValueListenableBuilder<UserRole>(
                  valueListenable: AppState.role,
                  builder: (context, role, _) {
                    return DropdownButtonFormField<UserRole>(
                      value: role,
                      decoration: const InputDecoration(prefixIcon: Icon(Icons.badge_outlined)),
                      items: const [
                        DropdownMenuItem(value: UserRole.client, child: Text('Cliente')),
                        DropdownMenuItem(value: UserRole.technician, child: Text('Técnico')),
                        DropdownMenuItem(value: UserRole.admin, child: Text('Admin')),
                      ],
                      onChanged: (v) {
                        if (v == null) return;
                        AppState.role.value = v;
                        AppState.tabIndex.value = 0; // vuelve al inicio del rol
                      },
                    );
                  },
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: AppColors.secondary.withOpacity(0.10),
                    border: Border.all(color: AppColors.secondary.withOpacity(0.18)),
                  ),
                  child: const Text('Consejo UX: mantener 4 tabs máximo por rol mejora la intuición.'),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),
        Card(
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.lock_outline, color: AppColors.secondary),
                title: Text('Seguridad', style: TextStyle(fontWeight: FontWeight.w900)),
                subtitle: Text('Auth/claims (lo conectas tú)'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.notifications_outlined, color: AppColors.secondary),
                title: Text('Notificaciones', style: TextStyle(fontWeight: FontWeight.w900)),
                subtitle: Text('Push / recordatorios (UI)'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
