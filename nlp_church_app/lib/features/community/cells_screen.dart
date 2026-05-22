import 'package:flutter/material.dart';

class CellsScreen extends StatelessWidget {
  const CellsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Find a cell near you...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 8,
              itemBuilder: (context, index) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.group)),
                title: Text('Grace Cell ${index + 1}'),
                subtitle: const Text('Meets Tuesdays at 7 PM'),
                trailing: ElevatedButton(onPressed: () {}, child: const Text('Join')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
