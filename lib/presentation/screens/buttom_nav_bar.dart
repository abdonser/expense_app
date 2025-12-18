import 'package:expense_app/presentation/screens/status_screen.dart';
import 'package:flutter/material.dart';

import '../../app/app_color.dart';
import 'add_screen.dart';
import 'home_screen.dart';
import 'list_screen.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int currentIndex = 0;
  List<Widget> screens = [
    const HomeScreen(),
    const ListScreen(),
    const AddScreen(),
    const StatusScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: screens[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          selectedItemColor: AppColor.scandColor,
          unselectedItemColor: Colors.white,
          showUnselectedLabels: true,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: "List"),
            BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: "Add"),
            BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_rounded), label: "Status"),
          ],
        ));
  }
}
