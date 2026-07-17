import 'package:flutter/material.dart';
import 'package:proyectoai/pages/grafico_page.dart';
import 'package:proyectoai/pages/historial_page.dart';
import 'package:proyectoai/pages/home_page.dart';
import 'package:proyectoai/pages/profile_page.dart';

class MainTabsPage extends StatefulWidget {
  const MainTabsPage({super.key});

  @override
  State<MainTabsPage> createState() => _MainTabsPageState();
}

class _MainTabsPageState extends State<MainTabsPage> {
  int _actualIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    HistorialPage(),
    Grafico(),
    ProfilePage(),
  ];

  void _onTabTapped(int index) {
    if (index < 0 || index >= _pages.length) {
      return;
    }

    setState(() {
      _actualIndex = index;
    });
  }

  Widget _buildTabItem(IconData icon, String label, int index) {
    final isSelected = _actualIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _onTabTapped(index),
      child: SizedBox(
        width: 60,
        height: 56,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Color(0xFF00C896) : Colors.grey),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Color(0xFF00C896) : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final safeIndex = (_actualIndex >= 0 && _actualIndex < _pages.length)
        ? _actualIndex
        : 0;

    return Scaffold(
      body: _pages[safeIndex],

      floatingActionButton: Transform.translate(
        offset: const Offset(0, 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              heroTag: 'main_fab',
              elevation: 2,
              onPressed: () {
                Navigator.pushNamed(context, '/nuevo');
              },
              backgroundColor: const Color(0xFF00C896),
              shape: CircleBorder(),
              child: const Icon(Icons.add, size: 28, color: Colors.white),
            ),
            SizedBox(height: 4),
            Text(
              'Add',
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ],
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 5,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTabItem(Icons.dashboard, 'Home', 0),
              _buildTabItem(Icons.history, 'History', 1),

              const SizedBox(width: 40),

              _buildTabItem(Icons.bar_chart, 'Stats', 2),
              _buildTabItem(Icons.person, 'Profile', 3),
            ],
          ),
        ),
      ),
    );
  }
}
