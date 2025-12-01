
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';
import '../widgets/pill.dart';
import '../theme/app_theme.dart';
import '../routes.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final _q = TextEditingController();
  EquipmentType? _type;

  final items = const [
    Equipment(id: '1', name: 'Cámara Sony A7 III', type: EquipmentType.camera, status: EquipmentStatus.available, code: 'CAM-001', spec: 'Full Frame · 4K · E-mount'),
    Equipment(id: '2', name: 'Micrófono Rode NTG4+', type: EquipmentType.audio, status: EquipmentStatus.reserved, code: 'AUD-014', spec: 'Shotgun · 48kHz · +Gain'),
    Equipment(id: '3', name: 'Trípode Manfrotto 190X', type: EquipmentType.accessory, status: EquipmentStatus.available, code: 'ACC-102', spec: '160cm · Head · Aluminio'),
    Equipment(id: '4', name: 'Canon C300 Mark II', type: EquipmentType.camera, status: EquipmentStatus.maintenance, code: 'CAM-010', spec: 'Cinema · 4K · XLR'),
  ];

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  List<Equipment> get filtered {
    final q = _q.text.trim().toLowerCase();
    return items.where((e) {
      final okQ = q.isEmpty || e.name.toLowerCase().contains(q) || e.code.toLowerCase().contains(q);
      final okT = _type == null || e.type == _type;
      return okQ && okT;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        SectionHeader(
          title: 'Equipos',
          subtitle: 'Busca y reserva en 2 toques.',
          trailing: Pill(icon: Icons.bolt, color: s.secondary, label: 'Rápido'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _q,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            hintText: 'Buscar por nombre o código',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _TypeChip(
                label: 'Cámaras',
                icon: Icons.photo_camera_outlined,
                selected: _type == EquipmentType.camera,
                onTap: () => setState(() => _type = _type == EquipmentType.camera ? null : EquipmentType.camera),
              ),
              const SizedBox(width: 8),
              _TypeChip(
                label: 'Audio',
                icon: Icons.mic_none_outlined,
                selected: _type == EquipmentType.audio,
                onTap: () => setState(() => _type = _type == EquipmentType.audio ? null : EquipmentType.audio),
              ),
              const SizedBox(width: 8),
              _TypeChip(
                label: 'Accesorios',
                icon: Icons.cable_outlined,
                selected: _type == EquipmentType.accessory,
                onTap: () => setState(() => _type = _type == EquipmentType.accessory ? null : EquipmentType.accessory),
              ),
              const SizedBox(width: 10),
              TextButton.icon(
                onPressed: () => setState(() { _type = null; _q.clear(); }),
                icon: const Icon(Icons.restart_alt),
                label: const Text('Limpiar'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text('${filtered.length} equipos', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
        const SizedBox(height: 10),
        ...filtered.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.hardEdge,
                child: InkWell(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.equipment, arguments: e),
                  child: ListTile(
                    leading: _TypeIcon(type: e.type),
                    title: Text(e.name, style: const TextStyle(fontWeight: FontWeight.w900)),
                    subtitle: Text('${e.code} · ${e.spec}'),
                    trailing: StatusBadge(status: e.status),
                  ),
                ),
              ),
            )),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.secondary.withOpacity(0.10),
            border: Border.all(color: AppColors.secondary.withOpacity(0.18)),
          ),
          child: const Text('Tip: toca un equipo para ver detalle y reservar en un flujo muy corto.'),
        ),
      ],
    );
  }
}

class _TypeChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TypeChip({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return ChoiceChip(
      selected: selected,
      onSelected: (_) => onTap(),
      label: Text(label),
      avatar: Icon(icon, size: 18, color: selected ? s.primary : null),
    );
  }
}

class _TypeIcon extends StatelessWidget {
  final EquipmentType type;
  const _TypeIcon({required this.type});

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    IconData icon;
    switch (type) {
      case EquipmentType.camera: icon = Icons.photo_camera_outlined; break;
      case EquipmentType.audio: icon = Icons.mic_none_outlined; break;
      case EquipmentType.accessory: icon = Icons.cable_outlined; break;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: s.secondary.withOpacity(0.14),
      ),
      child: Icon(icon, color: s.secondary),
    );
  }
}
