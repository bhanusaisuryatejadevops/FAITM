import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String title;
  final String? description;
  final String? projectId;
  final Timestamp? dueAt;
  final Timestamp? remindAt;
  final bool completed;
  final List<Map<String, dynamic>> subtasks;

  TaskModel({
    required this.id,
    required this.title,
    this.description,
    this.projectId,
    this.dueAt,
    this.remindAt,
    this.completed = false,
    this.subtasks = const [],
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'projectId': projectId,
        'dueAt': dueAt,
        'remindAt': remindAt,
        'completed': completed,
        'subtasks': subtasks,
      };

  factory TaskModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'],
      projectId: data['projectId'],
      dueAt: data['dueAt'],
      remindAt: data['remindAt'],
      completed: data['completed'] ?? false,
      subtasks: List<Map<String, dynamic>>.from(data['subtasks'] ?? []),
    );
  }
}
