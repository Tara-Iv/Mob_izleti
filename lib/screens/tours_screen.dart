import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/dummy_data.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/category_chip_widget.dart';
import 'package:easy_trip/widgets/tours/country_section_widget.dart';

class ToursScreen extends StatefulWidget {
  const ToursScreen({super.key});

  @override
  State<ToursScreen> createState() => _ToursScreenState();
}

class _ToursScreenState extends State<ToursScreen> {

  String selectedCountry = "Svi";

  @override
  Widget build(BuildContext context) {
    final List<String> countries = [
      "Svi",
      ...DummyData.tours.map((tour) => tour["country"] as String).toSet(),
    ];
    final List<Map<String, dynamic>> filteredTours = selectedCountry == "Svi"
        ? DummyData.tours
        : DummyData.tours
              .where((tour) => tour["country"] == selectedCountry)
              .toList();
    final List<String> groupedByCountry = filteredTours
        .map((tour) => tour["country"] as String)
        .toSet()
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Izleti")),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          const Center(
            child: TitlesTextWidget(
              label: "Svi izleti",
              fontSize: 28,
              color: AppColors.lightDarkPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: countries
                  .map(
                    (country) => CategoryChipWidget(
                      label: country,
                      isSelected: selectedCountry == country,
                      onTap: () {
                        setState(() {
                          selectedCountry = country;
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
          ...groupedByCountry.map(
            (country) => CountrySectionWidget(
              country: country,
              tours: filteredTours
                  .where((tour) => tour["country"] == country)
                  .toList(),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}