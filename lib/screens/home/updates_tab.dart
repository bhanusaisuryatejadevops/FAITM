import 'package:flutter/material.dart';

class UpdatesTab extends StatelessWidget {
  const UpdatesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(8), children: const [
      ListTile(title: Text('Welcome to FAITM'), subtitle: Text('Tap the mic to open AI assistant')),
    ]);
  }
}
