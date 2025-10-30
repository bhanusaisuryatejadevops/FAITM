import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool morningBrief = true;
  bool weeklyReview = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('General Settings')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SwitchListTile(title: const Text('Dark Mode'), value: darkMode, onChanged: (v) => setState(() => darkMode = v)),
          SwitchListTile(title: const Text('Morning Brief'), value: morningBrief, onChanged: (v) => setState(() => morningBrief = v)),
          if (morningBrief) ListTile(title: const Text('Morning Brief Time'), trailing: const Text('08:00 AM'), onTap: () {}),
          SwitchListTile(title: const Text('Weekly Review'), value: weeklyReview, onChanged: (v) => setState(() => weeklyReview = v)),
          if (weeklyReview) ListTile(title: const Text('Weekly Review Time'), trailing: const Text('Sunday 09:00 AM'), onTap: () {}),
        ],
      ),
    );
  }
}
