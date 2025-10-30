import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String? title;
  const TaskCard({super.key, this.title});

  static Widget placeholder() => const TaskCard(title: 'Example task — finish UI');

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(title ?? 'Untitled task'),
        subtitle: const Text('Due: Tomorrow 9:00 AM'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [Icon(Icons.alarm), SizedBox(height: 4), Icon(Icons.more_vert)],
        ),
      ),
    );
  }
}
