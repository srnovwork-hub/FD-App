import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/route_constants.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AM Shift Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _AlertBanner(),
          SizedBox(height: 16),
          _DashboardCard(title: 'Checklist progress', value: '0/10 tasks complete', subtitle: 'Start with required shift tasks.'),
          _DashboardCard(title: 'Open pass-on items', value: '3 open', subtitle: 'Includes carried-forward maintenance and guest issues.'),
          _DashboardCard(title: 'Upcoming actions', value: 'Arrivals and late checkout', subtitle: 'Review special requests and available LCO slots.'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go(RouteConstants.passOn),
        icon: const Icon(Icons.note_add),
        label: const Text('New Note'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.checklist), label: 'Checklist'),
          NavigationDestination(icon: Icon(Icons.forum), label: 'Pass-On'),
          NavigationDestination(icon: Icon(Icons.track_changes), label: 'Trackers'),
          NavigationDestination(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
        onDestinationSelected: (index) {
          final routes = [
            RouteConstants.dashboard,
            RouteConstants.checklist,
            RouteConstants.passOn,
            RouteConstants.trackers,
            RouteConstants.settings,
          ];
          context.go(routes[index]);
        },
      ),
    );
  }
}

class _AlertBanner extends StatelessWidget {
  const _AlertBanner();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Urgent and escalated items will appear here.'),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({required this.title, required this.value, required this.subtitle});

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text(value, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }
}
