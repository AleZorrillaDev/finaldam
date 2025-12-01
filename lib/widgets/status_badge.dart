
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final EquipmentStatus status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    late final Color c;
    late final String t;
    late final IconData i;

    switch (status) {
      case EquipmentStatus.available:
        c = AppColors.success; t = 'Disponible'; i = Icons.check_circle_outline;
        break;
      case EquipmentStatus.reserved:
        c = AppColors.warning; t = 'Reservado'; i = Icons.event_busy_outlined;
        break;
      case EquipmentStatus.maintenance:
        c = AppColors.accent; t = 'Mantenimiento'; i = Icons.build_circle_outlined;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.pill),
        color: c.withOpacity(0.12),
        border: Border.all(color: c.withOpacity(0.30)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(i, size: 16, color: c),
          const SizedBox(width: 6),
          Text(t, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: c)),
        ],
      ),
    );
  }
}
