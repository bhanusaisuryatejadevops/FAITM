import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  final String id;
  final String title;
  final String? body;
  final String type; // regular, checklist, shopping, recipe
  final List<Map<String, dynamic>> items;
  final Timestamp? createdAt;

  NoteModel({required this.id, required this.title, this.body, this.type='regular', this.items = const [], this.createdAt});

  Map<String, dynamic> toMap() => {
    'title': title,
    'body': body,
    'type': type,
    'items': items,
    'createdAt': createdAt ?? FieldValue.serverTimestamp(),
  };

  factory NoteModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return NoteModel(
      id: doc.id,
      title: data['title'] ?? '',
      body: data['body'],
      type: data['type'] ?? 'regular',
      items: List<Map<String,dynamic>>.from(data['items'] ?? []),
      createdAt: data['createdAt'],
    );
  }
}
