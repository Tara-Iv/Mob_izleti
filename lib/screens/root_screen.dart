import 'package:flutter/material.dart';
import 'package:easy_trip/screens/about_screen.dart';
import 'package:easy_trip/screens/bookings_screen.dart';
import 'package:easy_trip/screens/home_screen.dart';
import 'package:easy_trip/screens/profile_screen.dart';
import 'package:easy_trip/screens/tours_screen.dart';

class RootScreen extends StatefulWidget {
  static const routeName = '/RootScreen';
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late List<Widget> screens;
  int currentScreen = 0;
  late PageController controller;

  @override
  void initState() {
    super.initState();
    screens = const [
      HomeScreen(),
      ToursScreen(),
      AboutScreen(),
      BookingsScreen(),
      ProfileScreen(),
    ];
    controller = PageController(initialPage: currentScreen);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentScreen,
        elevation: 10,
        height: kBottomNavigationBarHeight + 10,
        onDestinationSelected: (index) {
          setState(() {
            currentScreen = index;
          });
          controller.jumpToPage(currentScreen);
        },
        destinations: const [
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: "Početna",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.travel_explore),
            icon: Icon(Icons.travel_explore_outlined),
            label: "Izleti",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.info),
            icon: Icon(Icons.info_outline),
            label: "O nama",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.luggage),
            icon: Icon(Icons.luggage_outlined),
            label: "Rezervacije",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.person),
            icon: Icon(Icons.person_outlined),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}