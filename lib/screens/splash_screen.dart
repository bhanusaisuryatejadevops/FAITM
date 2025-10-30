import 'package:flutter/material.dart';
import '../constants.dart';
import '../routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 900), () {
      Navigator.of(context).pushReplacementNamed('/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [BoxShadow(color: primaryColor.withOpacity(0.12), blurRadius: 12)],
              ),
              child: const Icon(Icons.record_voice_over, size: 64, color: primaryColor),
            ),
            const SizedBox(height: 16),
            Text(appName, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
