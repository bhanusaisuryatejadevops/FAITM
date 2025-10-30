import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/storage_service.dart';
import '../services/ai_service.dart';
import '../services/notification_service.dart';

final authServiceProvider = Provider<AuthService>((ref) => AuthService());
final firestoreServiceProvider = Provider((ref) => FirestoreService());
final storageServiceProvider = Provider((ref) => StorageService());
final aiServiceProvider = Provider((ref) => AIService());
final notificationServiceProvider = Provider((ref) => NotificationService());

final authStateProvider = StreamProvider((ref) {
  final auth = ref.read(authServiceProvider);
  return auth.authStateChanges();
});
