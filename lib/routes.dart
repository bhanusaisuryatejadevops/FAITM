import 'package:flutter/material.dart';
import 'screens/home/home_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/ai/ai_assistant_screen.dart';
import 'screens/task_editor/task_editor_screen.dart';
import 'screens/settings/settings_screen.dart';

final Map<String, WidgetBuilder> routes = {
  '/home': (ctx) => const HomeScreen(), // ✅ added 
  '/login': (ctx) => const LoginScreen(),
  '/signup': (ctx) => const SignupScreen(),
  '/profile': (ctx) => const ProfileScreen(),
  '/assistant': (ctx) => const AIAssistantScreen(),
  '/task_editor': (ctx) => const TaskEditorScreen(),
  '/settings': (ctx) => const SettingsScreen(),
};
