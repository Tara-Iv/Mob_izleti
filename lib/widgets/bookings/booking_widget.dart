import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/title_text.dart';
import 'package:easy_trip/widgets/tours/tour_image_widget.dart';

class BookingWidget extends StatelessWidget {
  const BookingWidget({super.key, required this.booking});

  final Map<String, dynamic> booking;

  String _statusText(String status) {
    switch (status) {
      case "confirmed":
        return "Potvrđena";
      case "cancelled":
        return "Otkazana";
      case "completed":
        return "Završena";
      default:
        return "Na čekanju";
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case "confirmed":
        return const Color(0xff198754);
      case "cancelled":
        return const Color(0xffdc3545);
      case "completed":
        return const Color(0xff0dcaf0);
      default:
        return const Color(0xffffc107);
    }
  }

  String _personsText(int numPersons) {
    return "$numPersons ${numPersons == 1 ? 'osoba' : 'osobe'}";
  }

  @override
  Widget build(BuildContext context) {
    final String status = booking["status"];
    final int numPersons = booking["numPersons"];
    final bool rated = booking["rated"] ?? false;

    return Card(
      color: AppColors.lightCardColor,
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TourImageWidget(
            imageUrl: booking["tourImage"],
            height: 150,
            borderRadius: 0,
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitlesTextWidget(
                            label: booking["tourName"],
                            fontSize: 18,
                            maxLines: 2,
                            color: AppColors.lightDarkPrimary,
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: _statusColor(status),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              _statusText(status),
                              style: TextStyle(
                                color:
                                    status == "pending" || status == "completed"
                                    ? Colors.black87
                                    : Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      MyAppFunctions.formatPrice(booking["totalPrice"]),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lightPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _detail(
                      Icons.calendar_month,
                      "Datum polaska",
                      booking["travelDate"],
                    ),
                    _detail(
                      Icons.groups,
                      "Broj osoba",
                      _personsText(numPersons),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _detail(
                      Icons.location_on,
                      "Kontakt",
                      booking["contactPhone"],
                    ),
                    _detail(
                      Icons.schedule,
                      "Rezervisano",
                      booking["createdAt"],
                    ),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "${MyAppFunctions.formatPrice(booking["price"])} × ${_personsText(numPersons)}",
                        style: const TextStyle(
                          color: AppColors.lightSubtitleColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    if (status == "pending" || status == "confirmed")
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xffdc3545),
                          side: const BorderSide(color: Color(0xffdc3545)),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () async {
                          await MyAppFunctions.showErrorOrWarningDialog(
                            context: context,
                            subtitle: "Da li ste sigurni da želite da otkažete rezervaciju?",
                            isError: false,
                            fct: () {},
                          );
                        },
                        icon: const Icon(Icons.delete, size: 16),
                        label: const Text("Otkaži rezervaciju"),
                      )
                    else if (status == "completed" && !rated)
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xffcc9a06),
                          side: const BorderSide(color: Color(0xffffc107)),
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.star, size: 16),
                        label: const Text("Ocenite izlet"),
                      )
                    else if (status == "completed" && rated)
                      const Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.green),
                          SizedBox(width: 4),
                          Text(
                            "Ocenjeno",
                            style: TextStyle(color: Colors.green),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(IconData icon, String label, String value) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.lightPrimary),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.lightSubtitleColor,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}