// lib/screens/about_screen.dart
import 'package:flutter/material.dart';
import '../models/user.dart';

class AboutScreen extends StatelessWidget {
  final User user;
  const AboutScreen({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final u = user;
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me'),
        leading: BackButton(onPressed: () => Navigator.pop(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Education', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...u.education.map((e) => ListTile(
            leading: const Icon(Icons.school),
            title: Text(e),
          )),
          const Divider(),
          Text('Skills', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: u.skills.map((s) => Chip(label: Text(s))).toList(),
          ),
          const Divider(),
          Text('Hobbies', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...u.hobbies.map((h) => ListTile(
            leading: const Icon(Icons.star),
            title: Text(h),
          )),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to Profile'),
          ),
        ],
      ),
    );
  }
}
