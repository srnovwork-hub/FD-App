import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          ListTile(leading: Icon(Icons.notifications), title: Text('Notification preferences')),
          ListTile(leading: Icon(Icons.dark_mode), title: Text('Dark/light mode')),
          ListTile(leading: Icon(Icons.switch_account), title: Text('Switch user')),
          ListTile(leading: Icon(Icons.logout), title: Text('Sign out')),
        ],
      ),
    );
  }
}
