import 'package:flutter/material.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/screens/inner_screen/tour_details.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/rating_widget.dart';
import 'package:easy_trip/widgets/tours/tour_image_widget.dart';

class PopularTourWidget extends StatelessWidget {
  const PopularTourWidget({super.key, required this.tour});

  final TourModel tour;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          await Navigator.pushNamed(
            context,
            TourDetailsScreen.routName,
            arguments: tour.id,
          );
        },
        child: SizedBox(
          width: 220,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TourImageWidget(imageUrl: tour.image, height: 130),
              const SizedBox(height: 8),
              TitlesTextWidget(
                label: tour.name,
                fontSize: 16,
                maxLines: 1,
                color: AppColors.lightDarkPrimary,
              ),
              const SizedBox(height: 4),
              RatingWidget(value: tour.rating, size: 14),
              const SizedBox(height: 4),
              SubtitleTextWidget(
                label: MyAppFunctions.formatPrice(tour.price),
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.lightPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}