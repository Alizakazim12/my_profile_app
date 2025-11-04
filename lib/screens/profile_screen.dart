// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../main.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatefulWidget {
  final User user;
  const ProfileScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedIndex = 0; // used if BottomNavigationBar used

  void _onItemTapped(int idx) {
    setState(() {
      _selectedIndex = idx;
      // optional: navigate to about when tapped
      if (idx == 1) Navigator.pushNamed(context, '/about');
    });
  }

  Widget contactCard() {
    final u = widget.user;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: Text(u.email),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.phone_outlined),
              title: Text(u.phone),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: Text(u.location),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not launch URL')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.user;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          // theme toggle
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () => MyProfileApp.of(context)?.toggleTheme(),
            tooltip: 'Toggle theme',
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // top circular profile
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              color: Theme.of(context).colorScheme.primary.withOpacity(0.06),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 56,
                    backgroundImage: const AssetImage('assets/images/profile.jpg'),
                    // fallback
                    onBackgroundImageError: (_, __) {},
                  ),
                  const SizedBox(height: 12),
                  Text(u.name, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(u.profession, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      u.bio,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),

            // contact card
            contactCard(),

            // Social icons
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.linked_camera),
                    tooltip: 'LinkedIn',
                    onPressed: () => _launchUrl('https://www.linkedin.com/'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.code),
                    tooltip: 'GitHub',
                    onPressed: () => _launchUrl('https://github.com/'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chat_bubble_outline),
                    tooltip: 'Twitter',
                    onPressed: () => _launchUrl('https://twitter.com/'),
                  ),
                ],
              ),
            ),

            // small about preview & skills chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Skills', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.user.skills.map((s) => Chip(label: Text(s))).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/about'),
        child: const Icon(Icons.info_outline),
        tooltip: 'About Me',
      ),

      // Bonus: bottom nav (optional). Comment this out if you prefer FAB only.
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About'),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
