import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TasksTab extends ConsumerWidget {
  const TasksTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    return authState.when(
      data: (user) {
        if (user == null) {
          return const Center(child: Text('Please sign in to see tasks'));
        }
        final uid = user.uid;
        final tasksAsync = ref.watch(firestoreServiceProvider).tasksStream(uid);
        return StreamBuilder<List<Map<String, dynamic>>>(
          stream: tasksAsync,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
            final list = snap.data ?? [];
            if (list.isEmpty) return const Center(child: Text('No tasks'));
            return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: list.length,
              itemBuilder: (ctx, i) {
                final t = list[i];
                return Card(
                  child: ListTile(
                    title: Text(t['title'] ?? 'Untitled'),
                    subtitle: Text(t['description'] ?? ''),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      IconButton(icon: const Icon(Icons.check), onPressed: () {
                        // mark complete
                        FirebaseFirestore.instance.collection('users').doc(uid).collection('tasks').doc(t['id']).update({'completed': true});
                      }),
                      IconButton(icon: const Icon(Icons.delete), onPressed: () {
                        FirebaseFirestore.instance.collection('users').doc(uid).collection('tasks').doc(t['id']).delete();
                      })
                    ]),
                  ),
                );
              }
            );
          }
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: \$e')),
    );
  }
}
