import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:easy_trip/main.dart';
import 'package:easy_trip/providers/bookings_provider.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/providers/user_provider.dart';

void main() {
  testWidgets('Aplikacija se pokreće i prikazuje donju navigaciju', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Početna'), findsOneWidget);
    expect(find.text('Izleti'), findsWidgets);
    expect(find.text('O nama'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
    expect(find.text('Rezervacije'), findsNothing);
  });

  testWidgets('Gost: detalji izleta -> prijava -> rezervacija', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.travel_explore_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Svi izleti'), findsOneWidget);

    await tester.tap(find.text('Obilazak Rima'));
    await tester.pumpAndSettle();
    expect(find.text('Detalji izleta'), findsOneWidget);

    await tester.ensureVisible(find.text('Prijavite se za rezervaciju'));
    await tester.tap(find.text('Prijavite se za rezervaciju'));
    await tester.pumpAndSettle();
    expect(find.text('Dobrodošli'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'vuk@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Prijavi se'));
    await tester.pumpAndSettle();

    expect(find.text('Rezervacija izleta'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_back_ios));
    await tester.pumpAndSettle();
    expect(find.text('Rezervacije'), findsOneWidget);
  });

  test('Nova rezervacija se pojavljuje u Mojim rezervacijama', () {
    final toursProvider = ToursProvider();
    final userProvider = UserProvider();
    final bookingsProvider = BookingsProvider();

    expect(
      userProvider.login(email: 'vuk@gmail.com', password: '123456'),
      isNull,
    );
    final user = userProvider.getUser!;
    final tour = toursProvider.findByTourId('2')!; // Duomo, max 10 osoba
    final date = DateTime.now().add(const Duration(days: 30));
    final before = bookingsProvider.getMyBookings(userId: user.id).length;

    expect(
      bookingsProvider.addBooking(
        tour: tour,
        user: user,
        numPersons: 4,
        travelDate: date,
        contactPhone: '0641234567',
      ),
      isNull,
    );
    expect(bookingsProvider.getMyBookings(userId: user.id).length, before + 1);
    expect(bookingsProvider.getAvailableSpots(tour: tour, date: date), 6);
    expect(
      bookingsProvider.addBooking(
        tour: tour,
        user: user,
        numPersons: 7,
        travelDate: date,
        contactPhone: '0641234567',
      ),
      contains('Nema dovoljno slobodnih mesta'),
    );
  });

  test('Izmena profila ostaje sačuvana, pogrešna lozinka ne prolazi', () {
    final userProvider = UserProvider();
    expect(
      userProvider.login(email: 'vuk@gmail.com', password: 'pogresna'),
      'Pogrešan email ili lozinka',
    );
    userProvider.login(email: 'vuk@gmail.com', password: '123456');
    userProvider.updateProfile(
      name: 'Vuk M.',
      email: 'vuk@gmail.com',
      password: 'novaLozinka',
    );
    expect(userProvider.getUser!.name, 'Vuk M.');
    userProvider.logout();
    expect(
      userProvider.login(email: 'vuk@gmail.com', password: 'novaLozinka'),
      isNull,
    );
  });

  test('Recenzija menja ocenu izleta, kao na backend-u', () {
    final toursProvider = ToursProvider();
    final userProvider = UserProvider();
    userProvider.login(email: 'vuk@gmail.com', password: '123456');
    toursProvider.addReview(
      tourId: '3',
      user: userProvider.getUser!,
      rating: 4,
      comment: 'Odlično',
    );
    final tour = toursProvider.findByTourId('3')!;
    expect(tour.reviews.length, 1);
    expect(tour.numReviews, 1);
    expect(tour.rating, 4.0);
  });
}