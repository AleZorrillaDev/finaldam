
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/section_header.dart';
import '../widgets/pill.dart';
import '../theme/app_theme.dart';
import '../routes.dart';

class ReserveArgs {
  final Equipment equipment;
  final DateTime? date;
  final TimeOfDay? start;
  final TimeOfDay? end;

  const ReserveArgs({required this.equipment, this.date, this.start, this.end});
}

class ReserveScreen extends StatefulWidget {
  final Object? args;
  const ReserveScreen({super.key, this.args});

  @override
  State<ReserveScreen> createState() => _ReserveScreenState();
}

class _ReserveScreenState extends State<ReserveScreen> {
  DateTime? _date;
  TimeOfDay? _start;
  TimeOfDay? _end;

  Equipment get _e => widget.args is Equipment
      ? widget.args as Equipment
      : const Equipment(id: 'x', name: 'Equipo', type: EquipmentType.camera, status: EquipmentStatus.available, code: '---', spec: '---');

  final _slots = const ['08:00', '09:00', '10:00', '11:00', '12:00', '14:00', '15:00', '16:00', '17:00'];

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      initialDate: now,
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _pick(bool start, String value) {
    final p = value.split(':');
    final t = TimeOfDay(hour: int.parse(p[0]), minute: int.parse(p[1]));
    setState(() => start ? _start = t : _end = t);
  }

  bool get _ready => _date != null && _start != null && _end != null;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Reservar')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          SectionHeader(
            title: 'Reserva rápida',
            subtitle: '1) Fecha  2) Hora  3) Firma  4) Listo',
            trailing: Pill(icon: Icons.flash_on, color: s.secondary, label: 'Simple'),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: s.secondary.withOpacity(0.14),
                ),
                child: Icon(Icons.photo_camera_outlined, color: s.secondary),
              ),
              title: Text(_e.name, style: const TextStyle(fontWeight: FontWeight.w900)),
              subtitle: Text('${_e.code} · ${_e.spec}'),
            ),
          ),
          const SizedBox(height: 12),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('1) Fecha', style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _date == null ? 'Selecciona una fecha' : '📅 ${_date!.day}/${_date!.month}/${_date!.year}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: _pickDate,
                        icon: const Icon(Icons.calendar_month_outlined),
                        label: const Text('Elegir'),
                      ),
                    ],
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
                  const Text('2) Hora inicio', style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _slots.map((t) {
                      final selected = _start?.format(context) == t;
                      return ChoiceChip(selected: selected, label: Text(t), onSelected: (_) => _pick(true, t));
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  const Text('Hora fin', style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _slots.map((t) {
                      final selected = _end?.format(context) == t;
                      return FilterChip(
                        selected: selected,
                        label: Text(t),
                        onSelected: (_) => _pick(false, t),
                        selectedColor: s.secondary.withOpacity(0.18),
                        side: BorderSide(color: s.secondary.withOpacity(selected ? 0.55 : 0.25)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _ready
                ? () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.signature,
                      arguments: ReserveArgs(equipment: _e, date: _date, start: _start, end: _end),
                    );
                  }
                : null,
            icon: const Icon(Icons.draw_outlined),
            label: const Text('Continuar a firma'),
          ),
          const SizedBox(height: 10),
          Text(
            'En producción: validar choques de reserva en Firestore.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
