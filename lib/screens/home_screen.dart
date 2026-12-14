import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/app_constants.dart';
import 'package:easy_trip/services/assets_manager.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          "${AssetsManager.imagePath}/logo.png",
          height: 40,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.lightDarkPrimary,
                    AppColors.lightPrimary,
                    AppColors.lightAccent,
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Column(
                children: [
                  TitlesTextWidget(
                    label: AppConstants.heroTitle,
                    fontSize: 30,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12),
                  SubtitleTextWidget(
                    label: AppConstants.heroSubtitle,
                    fontSize: 16,
                    color: Colors.white,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: TitlesTextWidget(
                label: "Kategorije",
                color: AppColors.lightDarkPrimary,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppConstants.categoriesList
                    .map((category) => Chip(label: Text(category)))
                    .toList(),
              ),
            ),
            const SizedBox(height: 25),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: TitlesTextWidget(
                label: "Popularni izleti",
                color: AppColors.lightDarkPrimary,
              ),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: SubtitleTextWidget(
                label: "Ovde će uskoro biti prikazani izleti.",
                fontSize: 16,
                color: AppColors.lightSubtitleColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}