import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskapp/pages/page2.dart';
import 'package:taskapp/pages/page3.dart';
import 'package:taskapp/pages/page4.dart';
import 'package:taskapp/pages/posts_screen.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    PostsScreen(),                     // With its own AppBar
    Page2Screen(),                     // No AppBar
    Page3Screen(),                     // No AppBar
    Page4Screen(),                     // No AppBar
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Posts'),
          BottomNavigationBarItem(icon: Icon(Icons.pageview), label: 'Page 2'),
          BottomNavigationBarItem(icon: Icon(Icons.upcoming), label: 'Coming Soon'),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'Page 4'),
        ],
      ),
    );
  }
}
