import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/app_constants.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/services/assets_manager.dart';
import 'package:easy_trip/widgets/footer_widget.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/category_chip_widget.dart';
import 'package:easy_trip/widgets/tours/country_section_widget.dart';
import 'package:easy_trip/widgets/tours/popular_tour_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // null = nijedna kategorija nije izabrana, prikazuju se svi izleti
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final toursProvider = Provider.of<ToursProvider>(context);
    final List<TourModel> tours = selectedCategory == null
        ? toursProvider.getTours
        : toursProvider.findByCategory(categoryName: selectedCategory!);
    // Popularni izleti = izleti sa ocenom 4.5 ili više (ne zavise od kategorije)
    final List<TourModel> popularTours = toursProvider.getPopularTours;
    final List<String> countries = tours
        .map((tour) => tour.country)
        .toSet()
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Image.asset("${AssetsManager.imagePath}/logo.png", height: 40),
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
                label: "Popularni izleti",
                color: AppColors.lightDarkPrimary,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 240,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: popularTours.length,
                itemBuilder: (context, index) {
                  return PopularTourWidget(
                    key: ValueKey(popularTours[index].id),
                    tour: popularTours[index],
                  );
                },
              ),
            ),
            const SizedBox(height: 15),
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
                children: toursProvider.getCategories
                    .map(
                      (category) => CategoryChipWidget(
                        label: category,
                        isSelected: selectedCategory == category,
                        onTap: () {
                          setState(() {
                            selectedCategory = selectedCategory == category
                                ? null
                                : category;
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
            ),
            if (selectedCategory != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                child: SubtitleTextWidget(
                  label:
                      "Kategorija: $selectedCategory (${tours.length} izleta). Kliknite ponovo da vidite sve.",
                  fontSize: 14,
                  color: AppColors.lightSubtitleColor,
                ),
              ),
            ...countries.map(
              (country) => CountrySectionWidget(
                country: country,
                tours: tours.where((tour) => tour.country == country).toList(),
              ),
            ),
            const FooterWidget(),
          ],
        ),
      ),
    );
  }
}