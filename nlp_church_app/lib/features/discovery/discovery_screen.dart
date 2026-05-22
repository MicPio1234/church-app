import 'package:flutter/material.dart';

class DiscoveryScreen extends StatelessWidget {
  const DiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Discover')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SearchBar(
                hintText: 'Search for anything...',
                leading: const Icon(Icons.search),
              ),
            ),
            _buildSection(context, 'Trending Sermons', 3),
            _buildSection(context, 'New Testimonies', 2),
            _buildSection(context, 'Upcoming Events', 2),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, int count) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(8),
            itemCount: count,
            itemBuilder: (context, index) => Container(
              width: 200,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Center(child: Text('Content $index')),
            ),
          ),
        ),
      ],
    );
  }
}
