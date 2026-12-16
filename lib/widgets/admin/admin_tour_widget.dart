import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/screens/admin/admin_tour_edit_screen.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/tours/tour_image_widget.dart';

class AdminTourWidget extends StatelessWidget {
  const AdminTourWidget({super.key, required this.tour});

  final TourModel tour;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.lightCardColor,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TourImageWidget(
                  imageUrl: tour.image,
                  height: 70,
                  width: 90,
                  borderRadius: 8,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tour.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tour.location,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.lightSubtitleColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          _badge(tour.category, AppColors.lightPrimary),
                          tour.available
                              ? _badge("Dostupno", const Color(0xff198754))
                              : _badge("Nedostupno", const Color(0xffdc3545)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            _infoRow("Država", tour.country),
            _infoRow("Trajanje", MyAppFunctions.durationText(tour.duration)),
            _infoRow("Cena", MyAppFunctions.formatPrice(tour.price)),
            _infoRow("Max. grupa", "${tour.maxGroupSize}"),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xffcc9a06),
                    side: const BorderSide(color: Color(0xffffc107)),
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AdminTourEditScreen.routName,
                      arguments: tour.id,
                    );
                  },
                  child: const Icon(Icons.edit, size: 18),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xffdc3545),
                    side: const BorderSide(color: Color(0xffdc3545)),
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: () async {
                    await MyAppFunctions.showErrorOrWarningDialog(
                      context: context,
                      subtitle:
                          "Da li ste sigurni da želite da obrišete ovaj izlet?",
                      isError: false,
                      confirmText: "Da, obriši",
                      cancelText: "Odustani",
                      fct: () {
                        Provider.of<ToursProvider>(
                          context,
                          listen: false,
                        ).deleteTour(tourId: tour.id);
                        MyAppFunctions.showSnackBar(
                          context: context,
                          message: "Izlet je obrisan.",
                        );
                      },
                    );
                  },
                  child: const Icon(Icons.delete, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color,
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

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.lightSubtitleColor),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}