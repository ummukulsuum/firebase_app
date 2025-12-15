
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DonorController extends ChangeNotifier {
  final CollectionReference donorsRef =
      FirebaseFirestore.instance.collection('donors');

  /// CREATE
  Future<void> addDonor({
    required String name,
    required String contact,
    required String bloodGroup,
  }) async {
    await donorsRef.add({
      'name': name,
      'contact': contact,
      'bloodGroup': bloodGroup,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  /// READ (Stream)
  Stream<QuerySnapshot> getDonors() {
    return donorsRef.orderBy('timestamp', descending: true).snapshots();
  }

  /// UPDATE
  Future<void> updateDonor({
    required String id,
    required String name,
    required String contact,
    required String bloodGroup,
  }) async {
    await donorsRef.doc(id).update({
      'name': name,
      'contact': contact,
      'bloodGroup': bloodGroup,
    });
  }

  /// DELETE
  Future<void> deleteDonor(String id) async {
    await donorsRef.doc(id).delete();
  }
}
