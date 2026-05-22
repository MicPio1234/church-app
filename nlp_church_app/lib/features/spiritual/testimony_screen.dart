import 'package:flutter/material.dart';

class TestimonyScreen extends StatelessWidget {
  const TestimonyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Testimonies')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) => Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(child: Icon(Icons.person)),
                    const SizedBox(width: 10),
                    const Text('Brother Mark', style: TextStyle(fontWeight: FontWeight.bold)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.green.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
                      child: const Text('Answered Prayer', style: TextStyle(color: Colors.green, fontSize: 10)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text('God healed me from chronic back pain after the last vigil. I am so grateful!'),
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Icon(Icons.thumb_up_outlined, size: 16),
                    SizedBox(width: 4),
                    Text('24'),
                    SizedBox(width: 16),
                    Icon(Icons.comment_outlined, size: 16),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: const Text('Share Testimony'),
        icon: const Icon(Icons.record_voice_over),
      ),
    );
  }
}
