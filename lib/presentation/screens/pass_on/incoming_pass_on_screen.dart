import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/route_constants.dart';

class IncomingPassOnScreen extends StatelessWidget {
  const IncomingPassOnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Incoming Pass-On')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Incoming Pass-On from Previous Shift',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text('Acknowledge each section before starting your shift.'),
          const SizedBox(height: 16),
          for (final section in const ['Front Desk', 'Housekeeping', 'Maintenance', 'Arrivals', 'Room Availability'])
            Card(
              child: CheckboxListTile(
                value: false,
                onChanged: (_) {},
                title: Text(section),
                subtitle: const Text('No synced items loaded in scaffold mode.'),
              ),
            ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => context.go(RouteConstants.dashboard),
            child: const Text('Acknowledge All & Start Shift'),
          ),
        ],
      ),
    );
  }
}
