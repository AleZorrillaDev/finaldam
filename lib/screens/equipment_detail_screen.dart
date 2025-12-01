
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/status_badge.dart';
import '../widgets/pill.dart';
import '../theme/app_theme.dart';
import '../routes.dart';

class EquipmentDetailScreen extends StatelessWidget {
  final Object? args;
  const EquipmentDetailScreen({super.key, this.args});

  @override
  Widget build(BuildContext context) {
    final Equipment e = args is Equipment
        ? args as Equipment
        : const Equipment(id: 'x', name: 'Equipo', type: EquipmentType.camera, status: EquipmentStatus.available, code: '---', spec: '---');

    final s = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(e.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: LinearGradient(
                        colors: [s.primary.withOpacity(0.95), AppColors.secondary.withOpacity(0.75)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Icon(_iconFor(e.type), color: Colors.white, size: 30),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                        const SizedBox(height: 6),
                        Text('${e.code} · ${e.spec}', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),
                        const SizedBox(height: 10),
                        StatusBadge(status: e.status),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              Pill(icon: Icons.photo_library_outlined, color: AppColors.primary, label: 'Fotos'),
              Pill(icon: Icons.verified_user_outlined, color: AppColors.info, label: 'Registro'),
              Pill(icon: Icons.schedule_outlined, color: AppColors.warning, label: 'Tiempo'),
              Pill(icon: Icons.shield_outlined, color: AppColors.secondary, label: 'Evidencia'),
            ],
          ),
          const SizedBox(height: 16),
          Text('Checklist rápido', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          const _ChecklistTile(icon: Icons.camera_alt_outlined, title: 'Cuerpo', subtitle: 'Botones, golpes, rayones.'),
          const _ChecklistTile(icon: Icons.center_focus_strong_outlined, title: 'Óptica', subtitle: 'Rayones, enfoque, anillos.'),
          const _ChecklistTile(icon: Icons.cable_outlined, title: 'Accesorios', subtitle: 'Batería, cargador, cables.'),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: e.status == EquipmentStatus.available
                ? () => Navigator.pushNamed(context, AppRoutes.reserve, arguments: e)
                : null,
            icon: const Icon(Icons.event_available_outlined),
            label: const Text('Reservar'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Volver'),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.secondary.withOpacity(0.10),
              border: Border.all(color: AppColors.secondary.withOpacity(0.18)),
            ),
            child: const Text('Diseño simple: detalle → reservar → firma → confirmación.'),
          ),
        ],
      ),
    );
  }

  static IconData _iconFor(EquipmentType t) {
    switch (t) {
      case EquipmentType.camera: return Icons.photo_camera_outlined;
      case EquipmentType.audio: return Icons.mic_none_outlined;
      case EquipmentType.accessory: return Icons.cable_outlined;
    }
  }
}

class _ChecklistTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _ChecklistTile({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: s.secondary.withOpacity(0.14),
          ),
          child: Icon(icon, color: s.secondary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
