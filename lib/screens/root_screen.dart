import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/providers/user_provider.dart';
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
  String currentScreen = "home";
  late PageController controller;

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = Provider.of<UserProvider>(context).isLoggedIn;

    final List<String> tabs = [
      "home",
      "tours",
      "about",
      if (isLoggedIn) "bookings",
      "profile",
    ];
    final List<Widget> screens = [
      const HomeScreen(),
      const ToursScreen(),
      const AboutScreen(),
      if (isLoggedIn) const BookingsScreen(),
      const ProfileScreen(),
    ];
    final List<NavigationDestination> destinations = [
      const NavigationDestination(
        selectedIcon: Icon(Icons.home),
        icon: Icon(Icons.home_outlined),
        label: "Početna",
      ),
      const NavigationDestination(
        selectedIcon: Icon(Icons.travel_explore),
        icon: Icon(Icons.travel_explore_outlined),
        label: "Izleti",
      ),
      const NavigationDestination(
        selectedIcon: Icon(Icons.info),
        icon: Icon(Icons.info_outline),
        label: "O nama",
      ),
      if (isLoggedIn)
        const NavigationDestination(
          selectedIcon: Icon(Icons.luggage),
          icon: Icon(Icons.luggage_outlined),
          label: "Rezervacije",
        ),
      const NavigationDestination(
        selectedIcon: Icon(Icons.person),
        icon: Icon(Icons.person_outlined),
        label: "Profil",
      ),
    ];

    if (!tabs.contains(currentScreen)) {
      currentScreen = "profile";
    }
    final int index = tabs.indexOf(currentScreen);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.hasClients && controller.page?.round() != index) {
        controller.jumpToPage(index);
      }
    });

    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        elevation: 10,
        height: kBottomNavigationBarHeight + 10,
        onDestinationSelected: (newIndex) {
          setState(() {
            currentScreen = tabs[newIndex];
          });
          controller.jumpToPage(newIndex);
        },
        destinations: destinations,
      ),
    );
  }
}