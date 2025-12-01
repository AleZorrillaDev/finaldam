
enum UserRole { client, technician, admin }

enum EquipmentType { camera, audio, accessory }
enum EquipmentStatus { available, reserved, maintenance }

class Equipment {
  final String id;
  final String name;
  final EquipmentType type;
  final EquipmentStatus status;
  final String code;
  final String spec;

  const Equipment({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    required this.code,
    required this.spec,
  });
}
