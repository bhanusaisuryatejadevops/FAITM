import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskEditorScreen extends ConsumerStatefulWidget {
  const TaskEditorScreen({super.key});

  @override
  ConsumerState<TaskEditorScreen> createState() => _TaskEditorScreenState();
}

class _TaskEditorScreenState extends ConsumerState<TaskEditorScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  DateTime? _dueDate;
  TimeOfDay? _dueTime;
  DateTime? _remindAt;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    return authState.when(
      data: (user) {
        if (user == null) return Scaffold(body: Center(child: Text('Sign in to add tasks')));
        final uid = user.uid;
        return Scaffold(
          appBar: AppBar(title: const Text('Add Task')),
          body: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextField(controller: _title, decoration: const InputDecoration(labelText: 'Title')),
                const SizedBox(height: 8),
                TextField(controller: _description, decoration: const InputDecoration(labelText: 'Description'), maxLines: 4),
                const SizedBox(height: 12),
                Row(children: [
                  ElevatedButton(onPressed: () async {
                    final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100));
                    if (d != null) setState(() => _dueDate = d);
                  }, child: const Text('Set Due Date')),
                  const SizedBox(width: 8),
                  ElevatedButton(onPressed: () async {
                    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                    if (t != null) setState(() => _dueTime = t);
                  }, child: const Text('Set Time')),
                  const SizedBox(width: 8),
                  ElevatedButton(onPressed: () async {
                    final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100));
                    if (d == null) return;
                    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                    if (t == null) return;
                    final dt = DateTime(d.year, d.month, d.day, t.hour, t.minute);
                    setState(() => _remindAt = dt);
                  }, child: const Text('Set Reminder')),
                ]),
                const Spacer(),
                Row(children: [Expanded(child: OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel'))), const SizedBox(width: 8), Expanded(child: ElevatedButton(onPressed: () async {
                  final data = {
                    'title': _title.text.trim(),
                    'description': _description.text.trim(),
                    'dueAt': _dueDate != null && _dueTime != null ? Timestamp.fromDate(DateTime(_dueDate!.year, _dueDate!.month, _dueDate!.day, _dueTime!.hour, _dueTime!.minute)) : null,
                    'remindAt': _remindAt != null ? _remindAt!.millisecondsSinceEpoch : null,
                    'completed': false,
                  };
                  await ref.read(firestoreServiceProvider).addTask(uid, data);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Task saved')));
                  Navigator.of(context).pop();
                }, child: const Text('Save')))])
              ],
            ),
          ),
        );
      },
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: \$e'))),
    );
  }
}
