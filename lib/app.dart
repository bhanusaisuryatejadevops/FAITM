import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme.dart';
import 'screens/splash_screen.dart';
import 'routes.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = false; // will connect to provider later
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Friendly AI Task Manager',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      // ✅ Use only home, not initialRoute or '/' in routes.dart
      home: const SplashScreen(),
      routes: routes, // <- this map no longer contains '/'
    );
  }
}
