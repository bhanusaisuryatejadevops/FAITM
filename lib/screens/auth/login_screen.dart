import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/auth_service.dart';
import '../../providers/providers.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final auth = ref.read(authServiceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 8),
            TextField(controller: _password, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: loading ? null : () async {
              setState(() => loading = true);
              try {
                await auth.signInWithEmail(_email.text.trim(), _password.text.trim());
                Navigator.of(context).pushReplacementNamed('/');
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              } finally {
                setState(() => loading = false);
              }
            }, child: const Text('Sign In')),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: loading ? null : () async {
              setState(() => loading = true);
              try {
                await auth.signInWithGoogle();
                Navigator.of(context).pushReplacementNamed('/');
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Google sign-in failed: $e')));
              } finally {
                setState(() => loading = false);
              }
            }, child: const Text('Sign in with Google')),
            const SizedBox(height: 12),
            TextButton(onPressed: () => Navigator.of(context).pushNamed('/signup'), child: const Text('Create account')),
          ],
        ),
      ),
    );
  }
}
