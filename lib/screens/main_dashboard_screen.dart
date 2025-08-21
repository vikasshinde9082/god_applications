// lib/screens/main_dashboard_screen.dart
import 'package:flutter/material.dart';
import 'devotional_screen.dart';
import 'petitions_screen.dart';

class MainDashboardScreen extends StatelessWidget {
  const MainDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Good morning!')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Choose Prayer', style: TextStyle(fontSize: 20)),
            _buildPrayerOption(
              context,
              'Devotional',
              Icons.book,
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => const DevotionalScreen())),
            ),
            _buildPrayerOption(
              context,
              'Petitions',
              Icons.format_list_bulleted,
                  () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => const PetitionsScreen())),
            ),
            // Other options...
          ],
        ),
      ),
    );
  }

  Widget _buildPrayerOption(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
        child: ListTile(
            leading: Icon(icon),
            title: Text(title),
            onTap: onTap,
            ),
        );
    }
}