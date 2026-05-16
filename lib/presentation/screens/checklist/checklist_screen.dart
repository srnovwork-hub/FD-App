import 'package:flutter/material.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = const [
      'Acknowledge incoming pass-on',
      'Review open guest issues',
      'Verify departure list',
      'Review arrivals and room assignments',
      'Prepare outgoing pass-on',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Shift Checklist')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tasks.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: LinearProgressIndicator(value: 0),
            );
          }
          final task = tasks[index - 1];
          return Card(
            child: CheckboxListTile(
              value: false,
              onChanged: (_) {},
              title: Text(task),
              subtitle: const Text('Tap to complete; long-press for note/photo in implementation.'),
            ),
          );
        },
      ),
    );
  }
}
