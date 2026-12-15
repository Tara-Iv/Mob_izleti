import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/screens/inner_screen/tour_details.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/rating_widget.dart';
import 'package:easy_trip/widgets/tours/tour_image_widget.dart';

class TourWidget extends StatelessWidget {
  const TourWidget({super.key, required this.tour});

  final Map<String, dynamic> tour;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final int numReviews = tour["numReviews"];
    return Card(
      color: AppColors.lightCardColor,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await Navigator.pushNamed(
            context,
            TourDetailsScreen.routName,
            arguments: tour,
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TourImageWidget(
                imageUrl: tour["image"],
                height: size.height * 0.22,
              ),
              const SizedBox(height: 12),
              TitlesTextWidget(
                label: tour["name"],
                fontSize: 18,
                maxLines: 2,
                color: AppColors.lightDarkPrimary,
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: AppColors.lightSubtitleColor,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: SubtitleTextWidget(
                      label: tour["location"],
                      fontSize: 14,
                      color: AppColors.lightSubtitleColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.schedule,
                    size: 16,
                    color: AppColors.lightSubtitleColor,
                  ),
                  const SizedBox(width: 4),
                  SubtitleTextWidget(
                    label: MyAppFunctions.durationText(tour["duration"]),
                    fontSize: 14,
                    color: AppColors.lightSubtitleColor,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightPrimary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      tour["category"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  RatingWidget(
                    value: tour["rating"],
                    text: numReviews > 0 ? "($numReviews)" : "Nema ocena",
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SubtitleTextWidget(
                label: MyAppFunctions.formatPrice(tour["price"]),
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