
import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../theme/app_theme.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const SectionHeader(
          title: 'Alertas',
          subtitle: 'Vencimientos, multas y avisos del sistema.',
        ),
        const SizedBox(height: 12),
        _AlertCard(
          icon: Icons.schedule_outlined,
          color: AppColors.warning,
          title: 'Préstamo por vencer',
          body: 'Tu cámara vence mañana a las 10:00.',
          time: 'Hace 2 h',
        ),
        const SizedBox(height: 10),
        _AlertCard(
          icon: Icons.warning_amber_rounded,
          color: AppColors.accent,
          title: 'Multa registrada',
          body: 'Retraso 1 día · Micrófono Rode NTG4+ · S/ 15.00',
          time: 'Ayer',
        ),
        const SizedBox(height: 10),
        _AlertCard(
          icon: Icons.info_outline,
          color: AppColors.secondary,
          title: 'Equipo disponible',
          body: 'Canon C300 salió de mantenimiento.',
          time: 'Hace 3 días',
        ),
      ],
    );
  }
}

class _AlertCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String body;
  final String time;

  const _AlertCard({required this.icon, required this.color, required this.title, required this.body, required this.time});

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
        subtitle: Text(body),
        trailing: Text(time, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
        onTap: () {},
      ),
    );
  }
}
