import 'package:flutter/material.dart';
import '../data/equipment_repo.dart';
import '../models/equipment_doc.dart';

class EquipmentFormScreen extends StatefulWidget {
  final EquipmentDoc? edit;

  const EquipmentFormScreen({super.key, this.edit});

  @override
  State<EquipmentFormScreen> createState() => _EquipmentFormScreenState();
}

class _EquipmentFormScreenState extends State<EquipmentFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController name;
  late final TextEditingController code;
  late final TextEditingController spec;

  EquipmentType type = EquipmentType.camera;
  EquipmentStatus status = EquipmentStatus.available;

  bool saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.edit;
    name = TextEditingController(text: e?.name ?? '');
    code = TextEditingController(text: e?.code ?? '');
    spec = TextEditingController(text: e?.spec ?? '');
    type = e?.type ?? EquipmentType.camera;
    status = e?.status ?? EquipmentStatus.available;
  }

  @override
  void dispose() {
    name.dispose();
    code.dispose();
    spec.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.edit != null;

    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Editar equipo' : 'Nuevo equipo')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: name,
              validator: (v) => v!.isEmpty ? 'Ingresa nombre' : null,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.text_fields),
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: code,
              validator: (v) => v!.isEmpty ? 'Ingresa código' : null,
              decoration: const InputDecoration(
                labelText: 'Código',
                prefixIcon: Icon(Icons.qr_code_2),
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: spec,
              decoration: const InputDecoration(
                labelText: 'Especificación',
                prefixIcon: Icon(Icons.info_outline),
              ),
            ),
            const SizedBox(height: 10),

            DropdownButtonFormField<EquipmentType>(
              value: type,
              items: EquipmentType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.name)))
                  .toList(),
              onChanged: (v) => setState(() => type = v!),
              decoration: const InputDecoration(
                labelText: 'Tipo',
                prefixIcon: Icon(Icons.category_outlined),
              ),
            ),

            const SizedBox(height: 10),
            DropdownButtonFormField<EquipmentStatus>(
              value: status,
              items: EquipmentStatus.values
                  .map((s) => DropdownMenuItem(value: s, child: Text(s.name)))
                  .toList(),
              onChanged: (v) => setState(() => status = v!),
              decoration: const InputDecoration(
                labelText: 'Estado',
                prefixIcon: Icon(Icons.toggle_on_outlined),
              ),
            ),

            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: saving ? null : () => _save(context),
              icon: const Icon(Icons.save),
              label: Text(saving ? 'Guardando...' : 'Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => saving = true);

    final editing = widget.edit != null;
    final e = EquipmentDoc(
      id: widget.edit?.id ?? '',
      name: name.text.trim(),
      code: code.text.trim(),
      spec: spec.text.trim(),
      type: type,
      status: status,
    );

    if (editing) {
      await EquipmentRepo.instance.update(e);
    } else {
      await EquipmentRepo.instance.create(e);
    }

    if (mounted) Navigator.pop(context);
  }
}
