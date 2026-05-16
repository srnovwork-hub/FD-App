import 'package:flutter/material.dart';

class TrackersScreen extends StatelessWidget {
  const TrackersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trackers = const [
      'Cooktop Tracker',
      'Extended Stay Tracker',
      'Out-of-Order Room Log',
      'Late Checkout Tracker',
      'Pet Fee Log',
      'DNR Lookup',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Trackers')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final tracker in trackers)
            Card(
              child: ListTile(
                title: Text(tracker),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
        ],
      ),
    );
  }
}
