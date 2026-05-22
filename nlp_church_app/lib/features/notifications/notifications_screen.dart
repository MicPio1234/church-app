import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.notifications_active, color: Colors.blue),
          title: Text('Live Notification $index'),
          subtitle: const Text('Pastor is live now! Join the stream.'),
          trailing: const Text('2h ago', style: TextStyle(fontSize: 10)),
        ),
      ),
    );
  }
}
