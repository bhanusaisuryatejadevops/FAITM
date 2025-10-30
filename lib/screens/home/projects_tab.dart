import 'package:flutter/material.dart';

class ProjectsTab extends StatelessWidget {
  const ProjectsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(8), children: const [
      Card(child: ListTile(title: Text('Personal app'), subtitle: Text('FAITM redesign'))),
    ]);
  }
}
