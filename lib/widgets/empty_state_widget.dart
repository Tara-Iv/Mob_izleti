import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    this.onPressed,
  });

  final IconData icon;
  final String title, subtitle, buttonText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.12,
            ),
            Icon(
              icon,
              size: size.height * 0.15,
              color: AppColors.lightPrimary,
            ),
            const SizedBox(
              height: 20,
            ),
            TitlesTextWidget(
              label: title,
              color: AppColors.lightDarkPrimary,
            ),
            const SizedBox(
              height: 15,
            ),
            SubtitleTextWidget(
              label: subtitle,
              fontSize: 16,
              color: AppColors.lightSubtitleColor,
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 25,
            ),
            ElevatedButton(
              onPressed: onPressed,
              child: Text(buttonText),
            ),
          ],
        ),
      ),
    );
  }
}