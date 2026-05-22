import 'package:flutter/material.dart';

class ContentScreen extends StatelessWidget {
  const ContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sermons & Resources')),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
              tabs: [Tab(text: 'Sermons'), Tab(text: 'E-Books')],
              labelColor: Colors.blue,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildContentList('Sermon'),
                  _buildContentList('Resource'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentList(String type) {
    return ListView.builder(
      itemCount: 15,
      itemBuilder: (context, index) => ListTile(
        leading: const Icon(Icons.description),
        title: Text('$type $index: Spiritual Depth'),
        subtitle: const Text('Pastor John Doe'),
        trailing: const Icon(Icons.download),
      ),
    );
  }
}
