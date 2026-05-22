import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Spiritual Courses')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) => Card(
          child: Column(
            children: [
              Container(height: 120, color: Colors.blueAccent, child: const Center(child: Icon(Icons.school, size: 50, color: Colors.white))),
              ListTile(
                title: Text('Foundations of Faith ${index + 1}'),
                subtitle: const Text('Progress: 4/10 Lessons'),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: LinearProgressIndicator(value: 0.4),
              ),
              TextButton(onPressed: () {}, child: const Text('Continue Learning')),
            ],
          ),
        ),
      ),
    );
  }
}
