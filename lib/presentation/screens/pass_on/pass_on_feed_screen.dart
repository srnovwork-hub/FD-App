import 'package:flutter/material.dart';

class PassOnFeedScreen extends StatelessWidget {
  const PassOnFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = const ['All', 'Front Desk', 'HK', 'Maintenance', 'Arrivals', 'Other'];

    return DefaultTabController(
      length: sections.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pass-On Feed'),
          bottom: TabBar(
            isScrollable: true,
            tabs: [for (final section in sections) Tab(text: section)],
          ),
        ),
        body: TabBarView(
          children: [
            for (final section in sections)
              ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.hotel)),
                      title: Text('$section notes'),
                      subtitle: const Text('Synced pass-on cards will appear here.'),
                      trailing: const Chip(label: Text('Open')),
                    ),
                  ),
                ],
              ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {},
          icon: const Icon(Icons.add),
          label: const Text('New Note'),
        ),
      ),
    );
  }
}
