import 'package:flutter/material.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        children: [
          _buildAdminTile(Icons.upload_file, 'Upload Content'),
          _buildAdminTile(Icons.rate_review, 'Moderate Testimonies'),
          _buildAdminTile(Icons.people, 'User Management'),
          _buildAdminTile(Icons.analytics, 'Giving Reports'),
        ],
      ),
    );
  }

  Widget _buildAdminTile(IconData icon, String label) {
    return Card(
      child: InkWell(
        onTap: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 10),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
