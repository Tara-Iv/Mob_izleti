import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/booking_model.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:easy_trip/providers/bookings_provider.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/bookings/status_badge_widget.dart';
import 'package:easy_trip/widgets/tours/tour_image_widget.dart';

class AdminBookingWidget extends StatelessWidget {
  const AdminBookingWidget({super.key, required this.booking});

  final BookingModel booking;

  @override
  Widget build(BuildContext context) {
    final UserModel? user = Provider.of<UserProvider>(context)
        .findByUserId(booking.userId);
    final bookingsProvider = Provider.of<BookingsProvider>(
      context,
      listen: false,
    );
    final String status = booking.status;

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
              children: [
                TourImageWidget(
                  imageUrl: booking.tourImage,
                  height: 55,
                  width: 70,
                  borderRadius: 8,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    booking.tourName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                StatusBadgeWidget(status: status),
              ],
            ),
            const Divider(height: 20),
            Row(
              children: [
                const Icon(
                  Icons.person,
                  size: 18,
                  color: AppColors.lightSubtitleColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user?.name ?? booking.userName),
                      Text(
                        user?.email ?? booking.userEmail,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.lightSubtitleColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.calendar_month,
                  size: 18,
                  color: AppColors.lightSubtitleColor,
                ),
                const SizedBox(width: 8),
                Text(MyAppFunctions.formatDate(booking.travelDate)),
                const SizedBox(width: 20),
                const Icon(
                  Icons.groups,
                  size: 18,
                  color: AppColors.lightSubtitleColor,
                ),
                const SizedBox(width: 8),
                Text("${booking.numPersons}"),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    MyAppFunctions.formatPrice(booking.totalPrice),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.lightPrimary,
                    ),
                  ),
                ),
                // Na čekanju: potvrdi ili otkaži
                if (status == "pending") ...[
                  _actionButton(
                    icon: Icons.check,
                    color: const Color(0xff198754),
                    onPressed: () {
                      bookingsProvider.confirmBooking(bookingId: booking.id);
                      MyAppFunctions.showSnackBar(
                        context: context,
                        message: "Rezervacija potvrđena.",
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  _actionButton(
                    icon: Icons.close,
                    color: const Color(0xffdc3545),
                    onPressed: () => _cancelFct(context, bookingsProvider),
                  ),
                ],
                // Potvrđena: može samo da se otkaže
                if (status == "confirmed")
                  _actionButton(
                    icon: Icons.close,
                    color: const Color(0xffdc3545),
                    onPressed: () => _cancelFct(context, bookingsProvider),
                  ),
                // Otkazana ili završena: može da se obriše
                if (status == "cancelled" || status == "completed")
                  _actionButton(
                    icon: Icons.delete,
                    color: const Color(0xffdc3545),
                    onPressed: () => _deleteFct(context, bookingsProvider),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _cancelFct(
    BuildContext context,
    BookingsProvider bookingsProvider,
  ) async {
    await MyAppFunctions.showErrorOrWarningDialog(
      context: context,
      subtitle: "Da li ste sigurni da želite da otkažete ovu rezervaciju?",
      isError: false,
      confirmText: "Da, otkaži",
      cancelText: "Odustani",
      fct: () {
        final String? error = bookingsProvider.cancelBooking(
          bookingId: booking.id,
        );
        MyAppFunctions.showSnackBar(
          context: context,
          message: error ?? "Rezervacija otkazana.",
          isError: error != null,
        );
      },
    );
  }

  Future<void> _deleteFct(
    BuildContext context,
    BookingsProvider bookingsProvider,
  ) async {
    await MyAppFunctions.showErrorOrWarningDialog(
      context: context,
      subtitle: "Obrisati ovu rezervaciju trajno? Biće obrisana i iz istorije korisnika.",
      isError: false,
      confirmText: "Da, obriši",
      cancelText: "Odustani",
      fct: () {
        final String? error = bookingsProvider.deleteBooking(
          bookingId: booking.id,
        );
        MyAppFunctions.showSnackBar(
          context: context,
          message: error ?? "Rezervacija obrisana.",
          isError: error != null,
        );
      },
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color),
        visualDensity: VisualDensity.compact,
      ),
      onPressed: onPressed,
      child: Icon(icon, size: 18),
    );
  }
}