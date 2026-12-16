import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/booking_model.dart';
import 'package:easy_trip/providers/bookings_provider.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/screens/auth/login.dart';
import 'package:easy_trip/screens/tours_screen.dart';
import 'package:easy_trip/widgets/bookings/booking_widget.dart';
import 'package:easy_trip/widgets/empty_state_widget.dart';
import 'package:easy_trip/widgets/message_widget.dart';

class BookingsScreen extends StatelessWidget {
  static const routName = "/BookingsScreen";
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final bookingsProvider = Provider.of<BookingsProvider>(context);

    if (!userProvider.isLoggedIn) {
      return Scaffold(
        appBar: AppBar(title: const Text("Moje rezervacije")),
        body: EmptyStateWidget(
          icon: Icons.luggage_outlined,
          title: "Moje rezervacije",
          subtitle: "Prijavite se na vaš nalog da biste videli rezervacije.",
          buttonText: "Prijava",
          onPressed: () {
            Navigator.pushNamed(context, LoginScreen.routName);
          },
        ),
      );
    }

    final List<BookingModel> bookings = bookingsProvider.getMyBookings(
      userId: userProvider.getUser!.id,
    );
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
          title: const Text("Moje rezervacije"),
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
        body: TabBarView(
          children: [
            _bookingsList(
              currentBookings,
              MessageWidget(
                child: Wrap(
                  children: [
                    const Text("Nemate aktivnih rezervacija. "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, ToursScreen.routName);
                      },
                      child: const Text(
                        "Pregledajte izlete",
                        style: TextStyle(
                          color: AppColors.lightPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _bookingsList(
              historyBookings,
              const MessageWidget(text: "Nemate istoriju rezervacija."),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingsList(List<BookingModel> list, Widget emptyMessage) {
    if (list.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Align(alignment: Alignment.topCenter, child: emptyMessage),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return BookingWidget(
          key: ValueKey(list[index].id),
          booking: list[index],
        );
      },
    );
  }
}