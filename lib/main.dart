import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_constants.dart';
import 'package:easy_trip/consts/theme_data.dart';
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
    );
  }
}