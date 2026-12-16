import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/booking_model.dart';
import 'package:easy_trip/providers/bookings_provider.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/admin/admin_booking_widget.dart';
import 'package:easy_trip/widgets/message_widget.dart';
import 'package:easy_trip/widgets/title_text.dart';

class AdminBookingsScreen extends StatelessWidget {
  static const routName = "/AdminBookingsScreen";
  const AdminBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingsProvider = Provider.of<BookingsProvider>(context);
    final List<BookingModel> bookings = bookingsProvider.getBookings;
    final List<BookingModel> currentBookings = bookings
        .where((b) => b.status == "pending" || b.status == "confirmed")
        .toList();
    final List<BookingModel> historyBookings = bookings
        .where((b) => b.status == "cancelled" || b.status == "completed")
        .toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Admin: Rezervacije"),
          bottom: TabBar(
            labelColor: AppColors.lightPrimary,
            unselectedLabelColor: AppColors.lightSubtitleColor,
            indicatorColor: AppColors.lightPrimary,
            tabs: [
              Tab(
                icon: const Icon(Icons.list),
                text: currentBookings.isEmpty
                    ? "Tekuće rezervacije"
                    : "Tekuće rezervacije (${currentBookings.length})",
              ),
              Tab(
                icon: const Icon(Icons.history),
                text: historyBookings.isEmpty
                    ? "Istorija"
                    : "Istorija (${historyBookings.length})",
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 12, 15, 4),
              child: Row(
                children: [
                  const Expanded(
                    child: TitlesTextWidget(
                      label: "Upravljanje rezervacijama",
                      fontSize: 20,
                      maxLines: 2,
                      color: AppColors.lightDarkPrimary,
                    ),
                  ),
                  // Potvrđene rezervacije sa prošlim datumom postaju završene
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xff0dcaf0),
                      side: const BorderSide(color: Color(0xff0dcaf0)),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () {
                      final String message = bookingsProvider
                          .completeExpiredBookings();
                      MyAppFunctions.showSnackBar(
                        context: context,
                        message: message,
                      );
                    },
                    icon: const Icon(Icons.sync, size: 18),
                    label: const Text("Završi istekle"),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _bookingsList(currentBookings, "Nema tekućih rezervacija."),
                  _bookingsList(historyBookings, "Istorija je prazna."),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingsList(List<BookingModel> list, String emptyText) {
    if (list.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Align(
          alignment: Alignment.topCenter,
          child: MessageWidget(text: emptyText),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return AdminBookingWidget(
          key: ValueKey(list[index].id),
          booking: list[index],
        );
      },
    );
  }
}