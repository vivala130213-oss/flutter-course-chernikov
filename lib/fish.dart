// Александр Юрьевич Черников • Flutter • ДЗ 6
import 'package:cloud_firestore/cloud_firestore.dart';

class Fish {
  final String id, title, description;
  const Fish(this.id, this.title, [this.description = '']);
  factory Fish.fromJson(Map<String, dynamic> m) => Fish(
    m['id'] as String,
    m['title'] as String,
    m['description'] as String? ?? '',
  );
  Map<String, dynamic> toJson() => {'title': title, 'description': description};
  factory Fish.fromFirestore(QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
      Fish.fromJson({...doc.data(), 'id': doc.id});
}
