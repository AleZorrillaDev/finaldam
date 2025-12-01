import 'package:cloud_firestore/cloud_firestore.dart';

class LoanStatus {
  static const pending = 'pending';
  static const approved = 'approved'; // opcional
  static const checkout = 'checkout';
  static const checkin = 'checkin';
  static const completed = 'completed';
  static const cancelled = 'cancelled';
}

class LoanDoc {
  final String id;
  final String userId;
  final String equipmentId;

  final DateTime date;
  final String startHour;
  final String endHour;

  final String status;
  final DateTime? createdAt;

  const LoanDoc({
    required this.id,
    required this.userId,
    required this.equipmentId,
    required this.date,
    required this.startHour,
    required this.endHour,
    required this.status,
    this.createdAt,
  });

  Map<String, dynamic> toCreate() {
    return {
      'userId': userId,
      'equipmentId': equipmentId,
      'date': Timestamp.fromDate(date),
      'startHour': startHour,
      'endHour': endHour,
      'status': LoanStatus.pending,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  static LoanDoc fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final d = snap.data()!;
    DateTime? tsToDate(dynamic v) => (v is Timestamp) ? v.toDate() : null;

    return LoanDoc(
      id: snap.id,
      userId: d['userId'],
      equipmentId: d['equipmentId'],
      date: tsToDate(d['date'])!,
      startHour: d['startHour'],
      endHour: d['endHour'],
      status: d['status'],
      createdAt: tsToDate(d['createdAt']),
    );
  }
}
