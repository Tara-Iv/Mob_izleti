import 'package:flutter/material.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/tour_widget.dart';

class CountrySectionWidget extends StatelessWidget {
  const CountrySectionWidget({
    super.key,
    required this.country,
    required this.tours,
  });

  final String country;
  final List<TourModel> tours;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(15, 20, 15, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitlesTextWidget(
                label: country,
                fontSize: 26,
                color: AppColors.lightDarkPrimary,
              ),
              const SizedBox(height: 8),
              Container(
                width: 60,
                height: 3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: const LinearGradient(
                    colors: [AppColors.lightPrimary, Color(0xff63b3ed)],
                  ),
                ),
              ),
            ],
          ),
        ),
        ...tours.map((tour) => TourWidget(key: ValueKey(tour.id), tour: tour)),
      ],
    );
  }
}