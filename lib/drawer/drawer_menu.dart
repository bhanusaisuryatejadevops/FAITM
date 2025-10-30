import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor.withOpacity(0.12)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                CircleAvatar(radius: 28, child: Icon(Icons.person, size: 28)),
                SizedBox(height: 8),
                Text('Your Name', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('you@example.com', style: TextStyle(fontSize: 12)),
              ]),
            ),
            ListTile(leading: const Icon(Icons.person), title: const Text('Profile'), onTap: () => Navigator.of(context).pushNamed('/profile')),
            ListTile(leading: const Icon(Icons.settings), title: const Text('General Settings'), onTap: () => Navigator.of(context).pushNamed('/settings')),
            ListTile(leading: const Icon(Icons.cloud), title: const Text('Integration Hub'), onTap: () {}),
            ListTile(leading: const Icon(Icons.share), title: const Text('Share FAITM'), onTap: () {
              Share.share('Check out FAITM: https://example.com/your-app-link');
            }),
            ListTile(leading: const Icon(Icons.logout), title: const Text('Logout'), onTap: () {}),
            ListTile(leading: const Icon(Icons.delete), title: const Text('Delete Account'), onTap: () {}),
            ListTile(leading: const Icon(Icons.info), title: const Text('About FAITM'), onTap: () {}),
            ListTile(leading: const Icon(Icons.privacy_tip), title: const Text('Privacy Policy'), onTap: () {}),
            ListTile(leading: const Icon(Icons.article), title: const Text('Terms of Service'), onTap: () {}),
            const Spacer(),
            Padding(padding: const EdgeInsets.all(12.0), child: ElevatedButton(onPressed: () {}, child: const Text('Sign Up / Sign In')))
          ],
        ),
      ),
    );
  }
}
