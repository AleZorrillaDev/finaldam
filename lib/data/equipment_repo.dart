import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/equipment_doc.dart';

class EquipmentRepo {
  EquipmentRepo._();
  static final instance = EquipmentRepo._();

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('equipments');

  Stream<List<EquipmentDoc>> watchAll() {
    return _col.orderBy('nameLower').snapshots().map((q) {
      return q.docs.map((d) => EquipmentDoc.fromSnap(d)).toList();
    });
  }

  Future<void> create(EquipmentDoc e) async {
    await _col.add(e.toJsonForCreate());
  }

  Future<void> update(EquipmentDoc e) async {
    await _col.doc(e.id).update(e.toJsonForWrite());
  }

  Future<void> delete(String id) async {
    await _col.doc(id).delete();
  }
}
