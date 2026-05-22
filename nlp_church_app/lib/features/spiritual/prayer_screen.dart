import 'package:flutter/material.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prayer Requests')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            title: Text('Healing for my family ($index)'),
            subtitle: const Text('Status: Pending'),
            trailing: Chip(label: Text(index % 2 == 0 ? 'Urgent' : 'General')),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showPrayerDialog(context),
        label: const Text('New Request'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _showPrayerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Submit Prayer Request'),
        content: const TextField(decoration: InputDecoration(hintText: 'Enter your request...')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Submit')),
        ],
      ),
    );
  }
}
