import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'NLP Church';
      case 1:
        return 'Live Stream';
      case 2:
        return 'Bible & Devotional';
      case 3:
        return 'Cell Groups';
      case 4:
        return 'My Profile';
      default:
        return 'NLP Church';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitle(navigationShell.currentIndex)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () => context.push('/notifications'),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/discovery'),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF0D47A1)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(radius: 30, backgroundColor: Colors.white, child: Icon(Icons.person, size: 40)),
                  SizedBox(height: 10),
                  Text('Welcome to NLP', style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
            ),
            _buildDrawerItem(context, Icons.video_library, 'Sermons & Content', () => context.push('/content')),
            _buildDrawerItem(context, Icons.school, 'Courses', () => context.push('/courses')),
            _buildDrawerItem(context, Icons.volunteer_activism, 'Prayer Requests', () => context.push('/prayer')),
            _buildDrawerItem(context, Icons.chat_bubble, 'Testimonies', () => context.push('/testimonies')),
            _buildDrawerItem(context, Icons.shopping_bag, 'NLP Shop', () => context.push('/shop')),
            _buildDrawerItem(context, Icons.card_giftcard, 'Giving & Partnerships', () => context.push('/giving')),
            const Divider(),
            _buildDrawerItem(context, Icons.admin_panel_settings, 'Admin Dashboard', () => context.push('/admin')),
          ],
        ),
      ),
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: navigationShell.currentIndex,
        onTap: _onTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: 'Live'),
          BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.bible), label: 'Bible'),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Cells'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Recommended for You', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildHeroCard(context),
          const SizedBox(height: 20),
          const Text('Quick Links', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            children: [
              _buildQuickLink(context, Icons.live_tv, 'Live', '/live'),
              _buildQuickLink(context, Icons.book, 'Devotional', '/bible'),
              _buildQuickLink(context, Icons.favorite, 'Prayer', '/prayer'),
              _buildQuickLink(context, Icons.card_giftcard, 'Give', '/giving'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Container(height: 200, color: Colors.blueGrey),
          Positioned(
            bottom: 16,
            left: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Sunday Service: Deep Faith', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ElevatedButton(onPressed: () => context.go('/live'), child: const Text('Join Now')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLink(BuildContext context, IconData icon, String label, String route) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: Theme.of(context).primaryColor),
          onPressed: () {
             if (route == '/live') {
               // Special handling for routes that are branches in shell
               context.go(route);
             } else if (route == '/bible') {
               context.go(route);
             } else {
               context.push(route);
             }
          },
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
