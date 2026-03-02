import 'package:flutter/material.dart';
import 'package:personel_project/component/bottom_tab.dart';
import 'package:personel_project/screens/Homepage_screen.dart';
import 'package:personel_project/screens/message_screen.dart';
import 'package:personel_project/screens/order_screen.dart';
import 'package:personel_project/screens/profile_screen.dart';
// import 'package:personel_project/screens/messages_screen.dart';
// import 'package:personel_project/widgets/bottom_nav.dart';

class MainHome extends StatefulWidget {
  const MainHome({super.key});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  int _selectedIndex = 0;

  // Pages for bottom nav
  final List<Widget> pages = [
    HomeScreen(), // index 0
    MyOrdersScreen(), // index 1
    MessagesScreen(), // index 2
    ProfileScreen(), // index 3
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],

      bottomNavigationBar: BottomNav(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
