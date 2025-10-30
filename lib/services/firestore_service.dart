import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';
import 'notification_service.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;
  final _notif = NotificationService();

  FirestoreService() {
    _db.settings = const Settings(persistenceEnabled: true);
    _notif.init();
  }

  // TASKS
  Future<DocumentReference> addTask(String uid, Map<String, dynamic> data) async {
    final docRef = await _db.collection('users').doc(uid).collection('tasks').add({...data, 'createdAt': FieldValue.serverTimestamp()});
    // schedule notification if remindAt provided (timestamp in milliseconds since epoch)
    try {
      if (data['remindAt'] != null) {
        final millis = data['remindAt'] is int ? data['remindAt'] : (data['remindAt'] as Timestamp).millisecondsSinceEpoch;
        final dt = DateTime.fromMillisecondsSinceEpoch(millis);
        await _notif.scheduleNotification(docRef.hashCode, data['title'] ?? 'Task Reminder', data['description'] ?? '', dt);
      }
    } catch (e) {
      // ignore scheduling errors
    }
    return docRef;
  }
  Stream<List<Map<String, dynamic>>> tasksStream(String uid) {
    return _db.collection('users').doc(uid).collection('tasks').orderBy('dueAt', descending: false).snapshots().map((snap) =>
        snap.docs.map((d) => {...d.data(), 'id': d.id}).toList());
  }

  // NOTES
  Future<DocumentReference> addNote(String uid, Map<String, dynamic> data) async {
    return await _db.collection('users').doc(uid).collection('notes').add({...data, 'createdAt': FieldValue.serverTimestamp()});
  }
  Stream<List<Map<String, dynamic>>> notesStream(String uid) {
    return _db.collection('users').doc(uid).collection('notes').orderBy('createdAt', descending: true).snapshots().map((snap) =>
        snap.docs.map((d) => {...d.data(), 'id': d.id}).toList());
  }

  // PROFILE
  Future<void> saveProfile(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).set(data, SetOptions(merge: true));
  }
}
