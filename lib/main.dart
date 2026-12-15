import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_constants.dart';
import 'package:easy_trip/consts/theme_data.dart';
import 'package:easy_trip/screens/auth/login.dart';
import 'package:easy_trip/screens/auth/register.dart';
import 'package:easy_trip/screens/bookings_screen.dart';
import 'package:easy_trip/screens/inner_screen/booking_screen.dart';
import 'package:easy_trip/screens/inner_screen/edit_profile_screen.dart';
import 'package:easy_trip/screens/inner_screen/tour_details.dart';
import 'package:easy_trip/screens/root_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: Styles.themeData(context: context),
      home: const RootScreen(),
      routes: {
        RootScreen.routeName: (context) => const RootScreen(),
        TourDetailsScreen.routName: (context) => const TourDetailsScreen(),
        BookingScreen.routName: (context) => const BookingScreen(),
        BookingsScreen.routName: (context) => const BookingsScreen(),
        EditProfileScreen.routName: (context) => const EditProfileScreen(),
        LoginScreen.routName: (context) => const LoginScreen(),
        RegisterScreen.routName: (context) => const RegisterScreen(),
      },
    );
  }
}