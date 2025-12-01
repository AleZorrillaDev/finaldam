import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../theme/app_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/signature_pad.dart';
import '../widgets/pill.dart';

import '../models/loan_doc.dart';
import '../data/loan_repo.dart';
import 'reserve_screen.dart';

class SignatureScreen extends StatefulWidget {
  final Object? args;
  const SignatureScreen({super.key, this.args});

  @override
  State<SignatureScreen> createState() => _SignatureScreenState();
}

class _SignatureScreenState extends State<SignatureScreen> {
  final GlobalKey<SignaturePadState> _padKey = GlobalKey<SignaturePadState>();
  bool _accepted = false;

  ReserveArgs? get _a =>
      widget.args is ReserveArgs ? widget.args as ReserveArgs : null;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Firma')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          SectionHeader(
            title: 'Aceptar y firmar',
            subtitle: 'Último paso para completar la reserva.',
            trailing: Pill(
                icon: Icons.verified_outlined,
                color: s.secondary,
                label: "Seguro"),
          ),

          const SizedBox(height: 12),

          // ---------- CONDICIONES ----------
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Condiciones (resumen)",
                      style: TextStyle(
                          fontWeight: FontWeight.w900, fontSize: 15)),
                  const SizedBox(height: 8),
                  const Text("• Cuidar el equipo y devolver a tiempo."),
                  const Text("• Fotos de estado al entregar y devolver."),
                  const Text("• Retraso genera multa automática."),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _openTerms(context),
                    icon: const Icon(Icons.article_outlined),
                    label: const Text("Ver completo"),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ---------- FIRMA ----------
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Firma",
                      style:
                          TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                  const SizedBox(height: 10),
                  SignaturePad(key: _padKey),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _padKey.currentState?.clear(),
                          icon: const Icon(Icons.restart_alt),
                          label: const Text("Limpiar"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () =>
                              setState(() => _accepted = !_accepted),
                          icon: Icon(_accepted
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked),
                          label: Text(_accepted ? "Aceptado" : "Aceptar"),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          // ---------- BOTÓN CONFIRMAR ----------
          FilledButton.icon(
            onPressed: _canConfirm ? () => _confirm(context) : null,
            icon: const Icon(Icons.check_circle_outline),
            label: const Text("Confirmar reserva"),
          ),

          const SizedBox(height: 10),

          // ---------- INFO VISUAL ----------
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.secondary.withOpacity(0.10),
              border:
                  Border.all(color: AppColors.secondary.withOpacity(0.18)),
            ),
            child: Text(_a == null
                ? "UI demo."
                : "Equipo: ${_a!.equipment.name}\n"
                  "Fecha: ${_fmtDate(_a!.date)} "
                  "${_a!.start?.format(context)}–${_a!.end?.format(context)}"),
          ),
        ],
      ),
    );
  }

  // ---------- VALIDACIÓN ----------
  bool get _canConfirm =>
      _accepted && (_padKey.currentState?.hasInk ?? false);

  static String _fmtDate(DateTime? d) =>
      d == null ? "-" : "${d.day}/${d.month}/${d.year}";

  // ============================================================
  //                   *** CONFIRMAR RESERVA ***
  // ============================================================

  Future<void> _confirm(BuildContext context) async {
    if (_a == null) return;

    // ⚠️ Aquí deberías usar el UID real del usuario
    const userId = "USER123";

    final loan = LoanDoc(
      id: "",
      userId: userId,
      equipmentId: _a!.equipment.id,
      date: _a!.date!,
      startHour: _a!.start!.format(context),
      endHour: _a!.end!.format(context),
      status: LoanStatus.pending,
    );

    await LoanRepo.instance.create(loan);

    if (!mounted) return;

    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Reserva confirmada"),
        content: const Text(
            "Se registró correctamente en Firestore.\nRecibirás notificación cuando esté aprobada."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // firma
              Navigator.pop(context); // reserva
              Navigator.pop(context); // detalle
            },
            child: const Text("Volver al inventario"),
          )
        ],
      ),
    );
  }

  // ============================================================
  //                         TÉRMINOS
  // ============================================================

  void _openTerms(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Condiciones completas",
                    style:
                        TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                SizedBox(height: 10),
                Text("1) Devolver equipo en fecha y hora acordadas."),
                Text("2) Retraso genera multa automática."),
                Text("3) Daños se reportan con fotos."),
                Text("4) Check-out y check-in con evidencia."),
              ],
            ),
          ),
        );
      },
    );
  }
}
