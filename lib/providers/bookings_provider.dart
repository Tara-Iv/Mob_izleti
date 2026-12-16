import 'package:flutter/material.dart';
import 'package:easy_trip/consts/dummy_data.dart';
import 'package:easy_trip/models/booking_model.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:uuid/uuid.dart';

class BookingsProvider with ChangeNotifier {
  final List<BookingModel> _bookings = DummyData.bookings
      .map((json) => BookingModel.fromJson(json))
      .toList();

  // Admin: sve rezervacije 
  List<BookingModel> get getBookings {
    return _bookings;
  }

  // Moje rezervacije 
  List<BookingModel> getMyBookings({required String userId}) {
    return _bookings.where((booking) => booking.userId == userId).toList();
  }

  BookingModel? findByBookingId(String bookingId) {
    if (_bookings.where((element) => element.id == bookingId).isEmpty) {
      return null;
    }
    return _bookings.firstWhere((element) => element.id == bookingId);
  }

  bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  int getAvailableSpots({required TourModel tour, required DateTime date}) {
    final int bookedSpots = _bookings
        .where(
          (booking) =>
              booking.tourId == tour.id &&
              _sameDay(booking.travelDate, date) &&
              booking.isCurrent,
        )
        .fold(0, (sum, booking) => sum + booking.numPersons);
    final int availableSpots = tour.maxGroupSize - bookedSpots;
    return availableSpots < 0 ? 0 : availableSpots;
  }

  // Nova rezervacija 
  String? addBooking({
    required TourModel tour,
    required UserModel user,
    required int numPersons,
    required DateTime travelDate,
    required String contactPhone,
  }) {
    final int availableSpots = getAvailableSpots(tour: tour, date: travelDate);
    if (availableSpots < numPersons) {
      return "Nema dovoljno slobodnih mesta za izabrani datum. Slobodno mesta: $availableSpots";
    }
    _bookings.add(
      BookingModel(
        id: const Uuid().v4(),
        userId: user.id,
        userName: user.name,
        userEmail: user.email,
        tourId: tour.id,
        tourName: tour.name,
        tourImage: tour.image,
        price: tour.price,
        numPersons: numPersons,
        totalPrice: tour.price * numPersons,
        travelDate: travelDate,
        contactPhone: contactPhone.trim(),
        status: "pending",
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
    return null;
  }

  // Otkazivanje (korisnik ili admin)
  String? cancelBooking({required String bookingId}) {
    final BookingModel? booking = findByBookingId(bookingId);
    if (booking == null) return "Rezervacija nije pronađena";
    if (booking.status == "cancelled") return "Rezervacija je već otkazana";
    booking.status = "cancelled";
    notifyListeners();
    return null;
  }

  // Admin: potvrda rezervacije
  void confirmBooking({required String bookingId}) {
    final BookingModel? booking = findByBookingId(bookingId);
    if (booking == null) return;
    booking.status = "confirmed";
    notifyListeners();
  }

  // Admin: trajno brisanje (samo otkazane ili završene)
  String? deleteBooking({required String bookingId}) {
    final BookingModel? booking = findByBookingId(bookingId);
    if (booking == null) return "Rezervacija nije pronađena";
    if (booking.isCurrent) {
      return "Možete obrisati samo otkazane ili završene rezervacije";
    }
    _bookings.removeWhere((element) => element.id == bookingId);
    notifyListeners();
    return null;
  }

  // Admin: "Završi istekle" - potvrđene rezervacije kojima je prošao datum
  String completeExpiredBookings() {
    final DateTime today = DateTime.now();
    int count = 0;
    for (final BookingModel booking in _bookings) {
      if (booking.status == "confirmed" && booking.travelDate.isBefore(today)) {
        booking.status = "completed";
        count++;
      }
    }
    notifyListeners();
    return "$count rezervacija označeno kao završeno";
  }

  // Posle recenzije rezervacija dobija oznaku "Ocenjeno"
  void markAsRated({required String bookingId}) {
    final BookingModel? booking = findByBookingId(bookingId);
    if (booking == null) return;
    booking.rated = true;
    notifyListeners();
  }
}