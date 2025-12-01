
import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../theme/app_theme.dart';

class MyLoansScreen extends StatelessWidget {
  const MyLoansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const SectionHeader(
          title: 'Mis préstamos',
          subtitle: 'Actuales y anteriores en un solo lugar.',
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.photo_camera_outlined, color: AppColors.secondary),
            title: const Text('Cámara Sony A7 III', style: TextStyle(fontWeight: FontWeight.w900)),
            subtitle: const Text('Devuelve: 11/05/2025 10:00'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: AppColors.warning.withOpacity(0.12),
              ),
              child: const Text('Vence pronto', style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.warning, fontSize: 12)),
            ),
            onTap: () => _openLoan(context),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: const Icon(Icons.mic_none_outlined, color: AppColors.success),
            title: const Text('Rode NTG4+', style: TextStyle(fontWeight: FontWeight.w900)),
            subtitle: const Text('Devuelto a tiempo · 03/05/2025'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _openHistory(context),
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
          child: const Text('Tip: desde aquí puedes ver detalle, evidencia y posibles multas.'),
        ),
      ],
    );
  }

  void _openLoan(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Préstamo actual', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                const SizedBox(height: 8),
                const Text('Equipo: Cámara Sony A7 III'),
                const Text('Entrega: 10/05/2025 10:00'),
                const Text('Devolución: 11/05/2025 10:00'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.photo_library_outlined),
                        label: const Text('Evidencia'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.done),
                        label: const Text('Cerrar'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openHistory(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Historial (mock)'),
        content: const Text('Aquí mostrarías préstamos pasados y multas si corresponde.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }
}
