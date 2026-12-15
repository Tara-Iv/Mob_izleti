import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/dummy_data.dart';
import 'package:easy_trip/widgets/bookings/booking_widget.dart';

class BookingsScreen extends StatelessWidget {
  static const routName = "/BookingsScreen";
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> bookings = DummyData.bookings;
    final List<Map<String, dynamic>> currentBookings = bookings
        .where((b) => b["status"] == "pending" || b["status"] == "confirmed")
        .toList();
    final List<Map<String, dynamic>> historyBookings = bookings
        .where((b) => b["status"] == "cancelled" || b["status"] == "completed")
        .toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Moje rezervacije"),
          bottom: TabBar(
            labelColor: AppColors.lightPrimary,
            unselectedLabelColor: AppColors.lightSubtitleColor,
            indicatorColor: AppColors.lightPrimary,
            tabs: [
              Tab(
                icon: const Icon(Icons.list),
                text: "Tekuće rezervacije (${currentBookings.length})",
              ),
              Tab(
                icon: const Icon(Icons.history),
                text: "Istorija (${historyBookings.length})",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _bookingsList(currentBookings, "Nemate aktivnih rezervacija."),
            _bookingsList(historyBookings, "Nemate istoriju rezervacija."),
          ],
        ),
      ),
    );
  }

  Widget _bookingsList(List<Map<String, dynamic>> list, String emptyText) {
    if (list.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xffcff4fc),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            emptyText,
            style: const TextStyle(color: Color(0xff055160)),
          ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return BookingWidget(booking: list[index]);
      },
    );
  }
}