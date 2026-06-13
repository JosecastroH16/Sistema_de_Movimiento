import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'events_screen.dart';
import 'control_screen.dart';
import 'info_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const _screens = [
    DashboardScreen(),
    EventsScreen(),
    ControlScreen(),
    InfoScreen(),
  ];

  static const _labels = ['Inicio', 'Eventos', 'Control', 'Info'];

  static const _icons = [
    Icons.dashboard_outlined,
    Icons.history,
    Icons.tune,
    Icons.info_outline,
  ];

  static const _activeIcons = [
    Icons.dashboard,
    Icons.history,
    Icons.tune,
    Icons.info,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: List.generate(4, (index) {
          final isSelected = _currentIndex == index;
          return BottomNavigationBarItem(
            icon: Icon(isSelected ? _activeIcons[index] : _icons[index]),
            label: _labels[index],
          );
        }),
      ),
    );
  }
}
