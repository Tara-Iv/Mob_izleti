import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/widgets/footer_widget.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/category_chip_widget.dart';
import 'package:easy_trip/widgets/tours/country_section_widget.dart';

class ToursScreen extends StatefulWidget {
  static const routName = "/ToursScreen";
  const ToursScreen({super.key});

  @override
  State<ToursScreen> createState() => _ToursScreenState();
}

class _ToursScreenState extends State<ToursScreen> {
  String selectedCountry = "Svi";

  @override
  Widget build(BuildContext context) {
    final toursProvider = Provider.of<ToursProvider>(context);
    final List<String> countries = ["Svi", ...toursProvider.getCountries];
    final List<TourModel> filteredTours = selectedCountry == "Svi"
        ? toursProvider.getTours
        : toursProvider.findByCountry(country: selectedCountry);
    final List<String> groupedByCountry = filteredTours
        .map((tour) => tour.country)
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
                  .where((tour) => tour.country == country)
                  .toList(),
            ),
          ),
          const FooterWidget(),
        ],
      ),
    );
  }
}