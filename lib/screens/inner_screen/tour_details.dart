import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/screens/auth/login.dart';
import 'package:easy_trip/screens/inner_screen/booking_screen.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/message_widget.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/rating_widget.dart';
import 'package:easy_trip/widgets/tours/tour_image_widget.dart';

class TourDetailsScreen extends StatefulWidget {
  static const routName = "/TourDetailsScreen";
  const TourDetailsScreen({super.key});

  @override
  State<TourDetailsScreen> createState() => _TourDetailsScreenState();
}

class _TourDetailsScreenState extends State<TourDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final String tourId = ModalRoute.of(context)!.settings.arguments as String;
    final toursProvider = Provider.of<ToursProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    final TourModel? tour = toursProvider.findByTourId(tourId);
    if (tour == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Detalji izleta")),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: MessageWidget(text: "Izlet nije pronađen", variant: "danger"),
        ),
      );
    }
    final int numReviews = tour.numReviews;
    final bool available = tour.available;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
        title: const Text("Detalji izleta"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TourImageWidget(
              imageUrl: tour.image,
              height: size.height * 0.32,
              borderRadius: 0,
            ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    color: AppColors.lightCardColor,
                    elevation: 0,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tour.name,
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.lightDarkPrimary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              _badge(tour.category),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: RatingWidget(
                            value: tour.rating,
                            text: numReviews > 0
                                ? "$numReviews ${numReviews == 1 ? 'recenzija' : 'recenzije'}"
                                : "Još nema recenzija",
                          ),
                        ),
                        const Divider(height: 1),
                        _infoRow(
                          Icons.location_on,
                          AppColors.lightPrimary,
                          tour.location,
                        ),
                        const Divider(height: 1),
                        _infoRow(
                          Icons.schedule,
                          AppColors.lightSubtitleColor,
                          "Trajanje: ${MyAppFunctions.durationText(tour.duration)}",
                        ),
                        const Divider(height: 1),
                        _infoRow(
                          Icons.groups,
                          AppColors.lightSubtitleColor,
                          "Maksimalna veličina grupe: ${tour.maxGroupSize}",
                        ),
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: SubtitleTextWidget(
                            label: tour.description,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Cena i dugme za rezervaciju
                  Card(
                    color: AppColors.lightCardColor,
                    elevation: 0,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  "Cena po osobi:",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SubtitleTextWidget(
                                label: MyAppFunctions.formatPrice(tour.price),
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: AppColors.lightPrimary,
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: available
                                  ? () {
                                      if (userProvider.isLoggedIn) {
                                        Navigator.pushNamed(
                                          context,
                                          BookingScreen.routName,
                                          arguments: tour.id,
                                        );
                                      } else {
                                        Navigator.pushNamed(
                                          context,
                                          LoginScreen.routName,
                                          arguments: {
                                            "redirect": BookingScreen.routName,
                                            "arguments": tour.id,
                                          },
                                        );
                                      }
                                    }
                                  : null,
                              child: Text(
                                !available
                                    ? "Nije dostupno"
                                    : userProvider.isLoggedIn
                                    ? "Rezerviši mesto"
                                    : "Prijavite se za rezervaciju",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const TitlesTextWidget(
                    label: "Recenzije",
                    fontSize: 24,
                    color: AppColors.lightDarkPrimary,
                  ),
                  const SizedBox(height: 12),
                  if (tour.reviews.isEmpty)
                    const MessageWidget(
                      text: "Još nema recenzija za ovaj izlet. Budite prvi koji će ga oceniti!",
                    )
                  else
                    ...tour.reviews.map(
                      (review) => Card(
                        color: AppColors.lightCardColor,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      review.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    MyAppFunctions.formatDate(review.createdAt),
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.lightSubtitleColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              RatingWidget(
                                value: review.rating.toDouble(),
                                size: 16,
                              ),
                              if (review.comment.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                SubtitleTextWidget(
                                  label: review.comment,
                                  fontSize: 15,
                                  color: AppColors.lightSubtitleColor,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lightPrimary,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, Color iconColor, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 10),
          Expanded(child: SubtitleTextWidget(label: text, fontSize: 16)),
        ],
      ),
    );
  }
}