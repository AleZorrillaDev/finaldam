import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../theme/app_theme.dart';
import 'admin_equipment_crud_screen.dart'; // IMPORTANTE

class AdminHubScreen extends StatelessWidget {
  const AdminHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const SectionHeader(
          title: 'Gestión',
          subtitle: 'Administra equipos, bloqueos, multas y permisos.',
        ),
        const SizedBox(height: 12),

        // 👉 CRUD REAL
        _Tile(
          icon: Icons.inventory_2_outlined,
          title: 'Equipos',
          subtitle: 'CRUD con Firestore',
          color: AppColors.secondary,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminEquipmentCrudScreen()),
            );
          },
        ),

        const SizedBox(height: 10),
        _Tile(
          icon: Icons.lock_clock,
          title: 'Bloqueos',
          subtitle: 'Mantenimiento y disponibilidad',
          color: AppColors.accent,
          onTap: () => _dialog(context, 'Bloqueos', 'Aquí iría gestión de bloqueos.'),
        ),
        const SizedBox(height: 10),
        _Tile(
          icon: Icons.warning_amber_rounded,
          title: 'Reglas de multa',
          subtitle: 'Tarifa por hora/día y tolerancia',
          color: AppColors.warning,
          onTap: () => _dialog(context, 'Reglas de multa', 'Configurar fórmula y tolerancia.'),
        ),
        const SizedBox(height: 10),
        _Tile(
          icon: Icons.manage_accounts_outlined,
          title: 'Roles y permisos',
          subtitle: 'Cliente / Técnico / Admin',
          color: AppColors.info,
          onTap: () => _dialog(context, 'Roles y permisos', 'Asignación de roles por usuario.'),
        ),
        const SizedBox(height: 10),
        _Tile(
          icon: Icons.receipt_long_outlined,
          title: 'Auditoría',
          subtitle: 'Historial de acciones (UI)',
          color: AppColors.primary,
          onTap: () => _dialog(context, 'Auditoría', 'Logs y trazabilidad por acción.'),
        ),

        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.secondary.withOpacity(0.10),
            border: Border.all(color: AppColors.secondary.withOpacity(0.18)),
          ),
          child: const Text('Diseño admin simple: lista de módulos → detalles con pantallas reales.'),
        ),
      ],
    );
  }

  void _dialog(BuildContext context, String title, String body) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: color.withOpacity(0.14),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
