import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final int currentYear = DateTime.now().year;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 30),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.lightDarkPrimary, AppColors.lightPrimary],
        ),
      ),
      child: Text(
        "© $currentYear EasyTrip. Sva prava zadržana.",
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
      ),
    );
  }
}