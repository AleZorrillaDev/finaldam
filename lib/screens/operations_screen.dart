
import 'package:flutter/material.dart';
import '../widgets/section_header.dart';
import '../theme/app_theme.dart';

class OperationsScreen extends StatefulWidget {
  const OperationsScreen({super.key});

  @override
  State<OperationsScreen> createState() => _OperationsScreenState();
}

class _OperationsScreenState extends State<OperationsScreen> {
  int _segment = 0; // 0 checkout, 1 checkin
  bool bodyOk = true;
  bool lensOk = true;
  bool accessoriesOk = true;
  final photos = [false, false, false];

  bool damaged = false;
  final notes = TextEditingController();

  @override
  void dispose() {
    notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        SectionHeader(
          title: 'Operaciones',
          subtitle: 'Una sola pantalla para Check‑out y Check‑in.',
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: s.secondary.withOpacity(0.12),
            ),
            child: Text('Técnico', style: TextStyle(fontWeight: FontWeight.w900, color: s.secondary)),
          ),
        ),
        const SizedBox(height: 12),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Check‑out'), icon: Icon(Icons.output_outlined)),
                ButtonSegment(value: 1, label: Text('Check‑in'), icon: Icon(Icons.input_outlined)),
              ],
              selected: {_segment},
              onSelectionChanged: (s) => setState(() => _segment = s.first),
            ),
          ),
        ),

        const SizedBox(height: 12),
        if (_segment == 0) _checkout(context) else _checkin(context),

        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(_segment == 0 ? 'Check‑out guardado (UI)' : 'Check‑in guardado (UI)'),
                backgroundColor: AppColors.secondary,
              ),
            );
          },
          icon: const Icon(Icons.save_outlined),
          label: const Text('Guardar'),
        ),
        const SizedBox(height: 10),
        Text(
          'En producción: aquí se guarda checklist + fotos + técnico + timestamps en Firestore/Storage.',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _checkout(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Column(
      children: [
        Card(
          child: ListTile(
            leading: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: s.secondary.withOpacity(0.14),
              ),
              child: Icon(Icons.qr_code_scanner, color: s.secondary),
            ),
            title: const Text('Seleccionar reserva', style: TextStyle(fontWeight: FontWeight.w900)),
            subtitle: const Text('Escanear/Buscar (mock)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                value: bodyOk,
                onChanged: (v) => setState(() => bodyOk = v),
                title: const Text('Cuerpo OK', style: TextStyle(fontWeight: FontWeight.w900)),
                secondary: const Icon(Icons.photo_camera_outlined, color: AppColors.secondary),
              ),
              SwitchListTile(
                value: lensOk,
                onChanged: (v) => setState(() => lensOk = v),
                title: const Text('Óptica OK', style: TextStyle(fontWeight: FontWeight.w900)),
                secondary: const Icon(Icons.center_focus_strong_outlined, color: AppColors.secondary),
              ),
              SwitchListTile(
                value: accessoriesOk,
                onChanged: (v) => setState(() => accessoriesOk = v),
                title: const Text('Accesorios completos', style: TextStyle(fontWeight: FontWeight.w900)),
                secondary: const Icon(Icons.cable_outlined, color: AppColors.secondary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _photoRow(context, title: 'Fotos de entrega'),
      ],
    );
  }

  Widget _checkin(BuildContext context) {
    return Column(
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.search, color: AppColors.secondary),
            title: const Text('Buscar préstamo', style: TextStyle(fontWeight: FontWeight.w900)),
            subtitle: const Text('Código o usuario (mock)'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 10),
        _photoRow(context, title: 'Fotos de devolución'),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CheckboxListTile(
                  value: damaged,
                  onChanged: (v) => setState(() => damaged = v ?? false),
                  title: const Text('Hay daños o faltantes', style: TextStyle(fontWeight: FontWeight.w900)),
                  subtitle: const Text('Si marcas esto, se abre reporte de daño (UI).'),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: notes,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(hintText: 'Notas (opcional)'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _photoRow(BuildContext context, {required String title}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(photos.length, (i) {
                final taken = photos[i];
                return GestureDetector(
                  onTap: () => setState(() => photos[i] = !photos[i]),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 86,
                    height: 86,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: taken ? AppColors.secondary.withOpacity(0.16) : Theme.of(context).colorScheme.surface,
                      border: Border.all(color: taken ? AppColors.secondary.withOpacity(0.65) : Theme.of(context).dividerColor),
                    ),
                    child: Icon(taken ? Icons.photo : Icons.photo_camera_outlined, color: taken ? AppColors.secondary : Colors.grey),
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
