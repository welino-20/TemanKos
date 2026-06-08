import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class KosProvider extends ChangeNotifier {
  List<DocumentSnapshot> daftarKos = [];

  Future<void> getKos() async {
    QuerySnapshot snapshot =
        await FirebaseFirestore.instance
            .collection("kos")
            .get();

    daftarKos = snapshot.docs;

    notifyListeners();
  }
}