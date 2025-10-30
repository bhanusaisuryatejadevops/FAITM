import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  File? _image;
  final _name = TextEditingController();
  final _email = TextEditingController();

  Future<void> _pickImage() async {
    final p = ImagePicker();
    final f = await p.pickImage(source: ImageSource.gallery, maxWidth: 800);
    if (f != null) setState(() => _image = File(f.path));
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authServiceProvider);
    final user = auth.currentUser;
    if (user == null) return Scaffold(body: Center(child: Text('Sign in to edit profile')));
    _email.text = user.email ?? '';
    _name.text = user.displayName ?? '';
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(children: [
          GestureDetector(onTap: _pickImage, child: CircleAvatar(radius: 48, backgroundImage: _image != null ? FileImage(_image!) : (user.photoURL != null ? NetworkImage(user.photoURL!) : null) as ImageProvider?, child: _image == null && user.photoURL == null ? const Icon(Icons.person, size: 48) : null)),
          const SizedBox(height: 12),
          TextField(controller: _name, decoration: const InputDecoration(labelText: 'Name')),
          const SizedBox(height: 8),
          TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
          const SizedBox(height: 16),
          Row(children: [ElevatedButton(onPressed: () async {
            // upload image if present
            String? photoUrl;
            if (_image != null) {
              photoUrl = await ref.read(storageServiceProvider).uploadProfileImage(user.uid, _image!);
            }
            await ref.read(firestoreServiceProvider).saveProfile(user.uid, {'name': _name.text.trim(), 'email': _email.text.trim(), 'photoUrl': photoUrl});
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved')));
          }, child: const Text('Save')), const SizedBox(width: 8), OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel'))])
        ]),
      ),
    );
  }
}
