import 'package:cloud_firestore/cloud_firestore.dart';

enum EquipmentType { camera, audio, accessory }
enum EquipmentStatus { available, reserved, maintenance }

String typeToStr(EquipmentType t) => t.name;
EquipmentType typeFromStr(String s) =>
    EquipmentType.values.firstWhere((e) => e.name == s, orElse: () => EquipmentType.camera);

String statusToStr(EquipmentStatus s) => s.name;
EquipmentStatus statusFromStr(String s) =>
    EquipmentStatus.values.firstWhere((e) => e.name == s, orElse: () => EquipmentStatus.available);

class EquipmentDoc {
  final String id;
  final String name;
  final String code;
  final String spec;
  final EquipmentType type;
  final EquipmentStatus status;
  final String? photoUrl;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const EquipmentDoc({
    required this.id,
    required this.name,
    required this.code,
    required this.spec,
    required this.type,
    required this.status,
    this.photoUrl,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJsonForWrite() {
    return {
      'name': name,
      'nameLower': name.toLowerCase(),
      'code': code,
      'codeLower': code.toLowerCase(),
      'spec': spec,
      'type': typeToStr(type),
      'status': statusToStr(status),
      'photoUrl': photoUrl,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  Map<String, dynamic> toJsonForCreate() {
    return {
      ...toJsonForWrite(),
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  static EquipmentDoc fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final d = snap.data() ?? {};
    DateTime? tsToDate(dynamic v) => (v is Timestamp) ? v.toDate() : null;

    return EquipmentDoc(
      id: snap.id,
      name: (d['name'] ?? '') as String,
      code: (d['code'] ?? '') as String,
      spec: (d['spec'] ?? '') as String,
      type: typeFromStr((d['type'] ?? 'camera') as String),
      status: statusFromStr((d['status'] ?? 'available') as String),
      photoUrl: d['photoUrl'] as String?,
      createdAt: tsToDate(d['createdAt']),
      updatedAt: tsToDate(d['updatedAt']),
    );
  }
}
