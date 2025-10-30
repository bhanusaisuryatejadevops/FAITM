import 'package:flutter/material.dart';
import 'tasks_tab.dart';
import 'notes_tab.dart';
import 'projects_tab.dart';
import 'updates_tab.dart';
import '../../widgets/mini_calendar.dart';
import '../../widgets/task_card.dart';
import '../../drawer/drawer_menu.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final tabs = const [
    TasksTab(),
    NotesTab(),
    ProjectsTab(),
    UpdatesTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const DrawerMenu(),
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),

      // 🧠 3-column dashboard layout
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            flex: 2,
            child: Column(
              children: const [
                SizedBox(height: 12),
                Text(
                  'Filters',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
          Flexible(
            flex: 5,
            child: Column(
              children: [
                const MiniCalendar(),
                const SizedBox(height: 8),
                TaskCard.placeholder(),
              ],
            ),
          ),
          Flexible(
            flex: 3,
            child: Column(
              children: const [
                SizedBox(height: 12),
                Text(
                  'Appointments',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),

      // 🧭 Bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.note), label: 'Notes'),
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: 'Projects'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Updates'),
        ],
      ),

      // ➕ Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          builder: (_) => _quickActions(),
        ),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  // ⚡ Quick Actions bottom sheet
  Widget _quickActions() {
    return Wrap(
      children: [
        ListTile(
          leading: const Icon(Icons.check_box),
          title: const Text('Add Task'),
          onTap: () => Navigator.of(context).pushNamed('/task_editor'),
        ),
        ListTile(
          leading: const Icon(Icons.calendar_today),
          title: const Text('Add Appointment'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.note_add),
          title: const Text('Add Note'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.mic),
          title: const Text('AI Task'),
          onTap: () => Navigator.of(context).pushNamed('/assistant'),
        ),
      ],
    );
  }
}
