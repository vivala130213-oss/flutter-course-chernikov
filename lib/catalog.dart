// Александр Юрьевич Черников • Flutter • ДЗ 5
import 'package:cloud_firestore/cloud_firestore.dart';

import 'fish.dart';

class Catalog {
  final items = FirebaseFirestore.instance.collection('fishes');
  Stream<List<Fish>> watch() => items.snapshots().map(
    (s) =>
        s.docs.map(Fish.fromFirestore).toList()
          ..sort((a, b) => a.title.compareTo(b.title)),
  );
  Future<void> add(Fish f) async {
    await items.add(f.toJson());
  }
}
