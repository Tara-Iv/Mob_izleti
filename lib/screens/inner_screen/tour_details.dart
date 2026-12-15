import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/screens/inner_screen/booking_screen.dart';
import 'package:easy_trip/services/my_app_functions.dart';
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
    // Izlet koji je poslat kroz Navigator.pushNamed(..., arguments: tour)
    final Map<String, dynamic> tour =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final int numReviews = tour["numReviews"];
    final bool available = tour["available"] ?? true;
    final List<Map<String, dynamic>> reviews = const [];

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
              imageUrl: tour["image"],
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
                                tour["name"],
                                softWrap: true,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.lightDarkPrimary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              _badge(tour["category"]),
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
                            value: tour["rating"],
                            text: numReviews > 0
                                ? "$numReviews ${numReviews == 1 ? 'recenzija' : 'recenzije'}"
                                : "Još nema recenzija",
                          ),
                        ),
                        const Divider(height: 1),
                        _infoRow(
                          Icons.location_on,
                          AppColors.lightPrimary,
                          tour["location"],
                        ),
                        const Divider(height: 1),
                        _infoRow(
                          Icons.schedule,
                          AppColors.lightSubtitleColor,
                          "Trajanje: ${MyAppFunctions.durationText(tour["duration"])}",
                        ),
                        const Divider(height: 1),
                        _infoRow(
                          Icons.groups,
                          AppColors.lightSubtitleColor,
                          "Maksimalna veličina grupe: ${tour["maxGroupSize"]}",
                        ),
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: SubtitleTextWidget(
                            label: tour["description"],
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
                                label: MyAppFunctions.formatPrice(
                                  tour["price"],
                                ),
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
                                      Navigator.pushNamed(
                                        context,
                                        BookingScreen.routName,
                                        arguments: tour,
                                      );
                                    }
                                  : null,
                              child: Text(
                                available ? "Rezerviši mesto" : "Nije dostupno",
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
                  if (reviews.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xffcff4fc),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "Još nema recenzija za ovaj izlet. Budite prvi koji će ga oceniti!",
                        style: TextStyle(color: Color(0xff055160)),
                      ),
                    )
                  else
                    ...reviews.map(
                      (review) => Card(
                        color: AppColors.lightCardColor,
                        child: ListTile(
                          title: Text(review["name"]),
                          subtitle: Text(review["comment"] ?? ""),
                          trailing: RatingWidget(
                            value: review["rating"],
                            size: 14,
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