
import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../theme/app_theme.dart';

class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const SectionHeader(
          title: 'Mantenimiento',
          subtitle: 'Bloqueos y reparaciones (simple).',
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Bloquear equipo', style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Código del equipo (mock)',
                    prefixIcon: Icon(Icons.qr_code_scanner),
                  ),
                ),
                const SizedBox(height: 10),
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Motivo (ej. lente rota, limpieza...)',
                    prefixIcon: Icon(Icons.edit_note_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.lock_outline),
                  label: const Text('Confirmar bloqueo'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text('Activos', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        _item('CAM-010', 'Canon C300 Mark II', 'Revisión sensor', AppColors.accent),
        const SizedBox(height: 10),
        _item('AUD-032', 'Wireless Kit', 'Intermitencia receptor', AppColors.warning),
      ],
    );
  }

  Widget _item(String code, String name, String reason, Color c) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: c.withOpacity(0.14)),
          child: Icon(Icons.build_circle_outlined, color: c),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text('$code · $reason'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
