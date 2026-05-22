import 'package:flutter/material.dart';

class ReplayArchiveScreen extends StatelessWidget {
  const ReplayArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Replay Archive')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) => Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: Container(width: 80, height: 60, color: Colors.grey),
            title: Text('Service Title $index'),
            subtitle: Text('Recorded on Oct ${index + 1}, 2023'),
            trailing: const Icon(Icons.play_arrow),
            onTap: () {},
          ),
        ),
      ),
    );
  }
}
