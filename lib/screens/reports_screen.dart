
import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../theme/app_theme.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const SectionHeader(
          title: 'Reportes',
          subtitle: 'KPIs rápidos para decisiones.',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _Kpi(label: 'Préstamos/mes', value: '48', icon: Icons.event_available_outlined),
            _Kpi(label: 'Equipos activos', value: '27', icon: Icons.inventory_2_outlined),
            _Kpi(label: 'Mantenimiento', value: '4', icon: Icons.build_circle_outlined),
            _Kpi(label: 'Multas/mes', value: '12', icon: Icons.warning_amber_rounded),
          ],
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Uso por tipo', style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 12),
                _Bar(label: 'Cámaras', value: 0.62, color: s.secondary),
                const SizedBox(height: 10),
                _Bar(label: 'Audio', value: 0.24, color: s.secondary),
                const SizedBox(height: 10),
                _Bar(label: 'Accesorios', value: 0.14, color: s.secondary),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.secondary.withOpacity(0.10),
            border: Border.all(color: AppColors.secondary.withOpacity(0.18)),
          ),
          child: const Text('En producción: filtros por fecha, exportación y paneles por rol.'),
        ),
      ],
    );
  }
}

class _Kpi extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _Kpi({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final w = (MediaQuery.of(context).size.width - 16 * 2 - 10) / 2;

    return SizedBox(
      width: w,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: s.secondary.withOpacity(0.14),
                ),
                child: Icon(icon, color: s.secondary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                    const SizedBox(height: 2),
                    Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _Bar({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 92, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w900))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 12,
              backgroundColor: Colors.grey.withOpacity(0.14),
              color: color,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text('${(value * 100).round()}%', style: const TextStyle(fontWeight: FontWeight.w900)),
      ],
    );
  }
}
