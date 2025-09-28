import 'package:flutter/material.dart';
import 'package:med_companion/screen/dashboard_screen.dart';
import 'package:med_companion/screen/flashcard_screen.dart';
import 'package:med_companion/screen/myart_screen.dart';
import 'package:med_companion/screen/planner_screen.dart';




class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigation();
}

class _BottomNavigation extends State<BottomNavigation> {
  int _selectedIndex = 0;
  final  List<Widget> _widgetOptions = <Widget>[
    DashboardScreen(),
    PlannerScreen(),
FlashcardsScreen(), 
MyArtScreen()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_note),
            label: 'Planner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.style),
            label: 'Flashcard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.palette),
            label: 'Art Corners',
          ),
        ],
        currentIndex: _selectedIndex,
        unselectedItemColor: Colors.blue,
        unselectedLabelStyle: TextStyle(
          fontSize: 10,
          color: Colors.blue,
        ),
        selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,
      ),
    );
  }
}