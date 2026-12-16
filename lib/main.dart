import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_constants.dart';
import 'package:easy_trip/consts/theme_data.dart';
import 'package:easy_trip/providers/bookings_provider.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/screens/admin/admin_bookings_screen.dart';
import 'package:easy_trip/screens/admin/admin_tour_edit_screen.dart';
import 'package:easy_trip/screens/admin/admin_tours_screen.dart';
import 'package:easy_trip/screens/admin/admin_user_edit_screen.dart';
import 'package:easy_trip/screens/admin/admin_users_screen.dart';
import 'package:easy_trip/screens/auth/login.dart';
import 'package:easy_trip/screens/auth/register.dart';
import 'package:easy_trip/screens/bookings_screen.dart';
import 'package:easy_trip/screens/inner_screen/booking_screen.dart';
import 'package:easy_trip/screens/inner_screen/edit_profile_screen.dart';
import 'package:easy_trip/screens/inner_screen/tour_details.dart';
import 'package:easy_trip/screens/root_screen.dart';
import 'package:easy_trip/screens/tours_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ToursProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => BookingsProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // U Chrome-u liste mogu da se prevlače i mišem (npr. Popularni izleti)
        scrollBehavior: const AppScrollBehavior(),
        title: AppConstants.appName,
        theme: Styles.themeData(context: context),
        home: const RootScreen(),
        routes: {
          RootScreen.routeName: (context) => const RootScreen(),
          ToursScreen.routName: (context) => const ToursScreen(),
          TourDetailsScreen.routName: (context) => const TourDetailsScreen(),
          BookingScreen.routName: (context) => const BookingScreen(),
          BookingsScreen.routName: (context) => const BookingsScreen(),
          EditProfileScreen.routName: (context) => const EditProfileScreen(),
          LoginScreen.routName: (context) => const LoginScreen(),
          RegisterScreen.routName: (context) => const RegisterScreen(),
          // Admin ekrani
          AdminToursScreen.routName: (context) => const AdminToursScreen(),
          AdminTourEditScreen.routName: (context) =>
              const AdminTourEditScreen(),
          AdminBookingsScreen.routName: (context) =>
              const AdminBookingsScreen(),
          AdminUsersScreen.routName: (context) => const AdminUsersScreen(),
          AdminUserEditScreen.routName: (context) =>
              const AdminUserEditScreen(),
        },
      ),
    );
  }
}

// Na telefonu se lista prevlači prstom, a u Chrome-u Flutter podrazumevano
// ne dozvoljava prevlačenje mišem. Ovde dodajemo i miš.
class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}