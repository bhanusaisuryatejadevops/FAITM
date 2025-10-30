import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';

class NotesTab extends ConsumerWidget {
  const NotesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    return authState.when(
      data: (user) {
        if (user == null) return const Center(child: Text('Sign in to view notes'));
        final uid = user.uid;
        final notesStream = ref.read(firestoreServiceProvider).notesStream(uid);
        return Column(children: [
          Expanded(child: StreamBuilder<List<Map<String, dynamic>>>(
            stream: notesStream,
            builder: (context, snap) {
              if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
              final list = snap.data ?? [];
              if (list.isEmpty) return const Center(child: Text('No notes'));
              return ListView.builder(itemCount: list.length, itemBuilder: (ctx, i) {
                final n = list[i];
                return Card(child: ListTile(title: Text(n['title'] ?? ''), subtitle: Text(n['body'] ?? '')));
              });
            },
          )),
          Padding(padding: const EdgeInsets.all(8.0), child: ElevatedButton(onPressed: () => _createSampleNote(context, uid, ref), child: const Text('Add sample note')))
        ]);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => Center(child: Text('Error: \$e')),
    );
  }

  void _createSampleNote(BuildContext context, String uid, WidgetRef ref) async {
    await ref.read(firestoreServiceProvider).addNote(uid, {'title': 'New note', 'body': 'Note body'});
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Note saved')));
  }
}
