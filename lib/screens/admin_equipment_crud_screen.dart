import 'package:flutter/material.dart';
import '../data/equipment_repo.dart';
import '../models/equipment_doc.dart';
import '../theme/app_theme.dart';
import 'equipment_form_screen.dart';

class AdminEquipmentCrudScreen extends StatelessWidget {
  const AdminEquipmentCrudScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Equipos (CRUD)')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const EquipmentFormScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Nuevo'),
      ),
      body: StreamBuilder<List<EquipmentDoc>>(
        stream: EquipmentRepo.instance.watchAll(),
        builder: (context, snap) {
          if (snap.hasError) {
            return const Center(child: Text('Error cargando equipos'));
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snap.data!;
          if (items.isEmpty) {
            return const Center(child: Text('Sin equipos. Crea el primero.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final e = items[i];

              final color = switch (e.status) {
                EquipmentStatus.available => AppColors.success,
                EquipmentStatus.reserved => AppColors.warning,
                EquipmentStatus.maintenance => AppColors.accent,
              };

              return Card(
                child: ListTile(
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: color.withOpacity(0.14),
                    ),
                    child: Icon(Icons.inventory_2_outlined, color: color),
                  ),
                  title: Text(
                    e.name,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  subtitle: Text('${e.code} · ${e.type.name} · ${e.status.name}'),
                  trailing: PopupMenuButton<String>(
                    onSelected: (v) async {
                      if (v == 'edit') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => EquipmentFormScreen(edit: e)),
                        );
                      } else if (v == 'delete') {
                        _confirmDelete(context, e);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'edit', child: Text('Editar')),
                      PopupMenuItem(value: 'delete', child: Text('Eliminar')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _confirmDelete(BuildContext context, EquipmentDoc e) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar equipo'),
        content: Text('¿Eliminar "${e.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (ok == true) {
      await EquipmentRepo.instance.delete(e.id);
    }
  }
}
