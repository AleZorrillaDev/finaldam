import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/loan_doc.dart';

class LoanRepo {
  LoanRepo._();
  static final instance = LoanRepo._();

  CollectionReference<Map<String, dynamic>> get col =>
      FirebaseFirestore.instance.collection('loans');

  Future<void> create(LoanDoc loan) async {
    await col.add(loan.toCreate());
  }

  Future<void> updateStatus(String id, String status) async {
    await col.doc(id).update({'status': status});
  }

  Stream<List<LoanDoc>> watchMyLoans(String userId) {
    return col
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((q) => q.docs.map((d) => LoanDoc.fromSnap(d)).toList());
  }

  Stream<List<LoanDoc>> watchPending() {
    return col
        .where('status', isEqualTo: LoanStatus.pending)
        .snapshots()
        .map((q) => q.docs.map((d) => LoanDoc.fromSnap(d)).toList());
  }
}
