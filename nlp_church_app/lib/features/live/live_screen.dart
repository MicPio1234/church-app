import 'package:flutter/material.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 250,
            color: Colors.black,
            child: const Center(
              child: Icon(Icons.play_circle_fill, color: Colors.white, size: 64),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Text('1.2k Watching', style: TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(icon: const Icon(Icons.favorite, color: Colors.red), onPressed: () {}),
                IconButton(icon: const Icon(Icons.emoji_emotions, color: Colors.orange), onPressed: () {}),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 20,
              itemBuilder: (context, index) => ListTile(
                leading: const CircleAvatar(radius: 15),
                title: Text('User $index', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                subtitle: const Text('Amen! Praise the Lord!', style: TextStyle(fontSize: 14)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(hintText: 'Type a message...', border: OutlineInputBorder()),
                  ),
                ),
                IconButton(icon: const Icon(Icons.send), onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
