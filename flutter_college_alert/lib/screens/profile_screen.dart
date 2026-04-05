import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
              SizedBox(width: 12),
              Expanded(
                child: Text('User Name\nuser@example.com', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Settings', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          ListTile(leading: const Icon(Icons.notifications), title: const Text('Notifications')),
          ListTile(leading: const Icon(Icons.palette), title: const Text('Theme')),
          ListTile(leading: const Icon(Icons.help_outline), title: const Text('Help & Support')),
        ],
      ),
    );
  }
}
