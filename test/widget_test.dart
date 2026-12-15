import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:easy_trip/main.dart';

void main() {
  testWidgets('Aplikacija se pokreće i prikazuje donju navigaciju',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Početna'), findsOneWidget);
    expect(find.text('Izleti'), findsWidgets);
    expect(find.text('O nama'), findsOneWidget);
    expect(find.text('Rezervacije'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });

  testWidgets('Klik na izlet otvara detalje, pa rezervaciju',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Prelazak na tab "Izleti"
    await tester.tap(find.byIcon(Icons.travel_explore_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Svi izleti'), findsOneWidget);

    // Klik na karticu izleta
    await tester.tap(find.text('Obilazak Rima'));
    await tester.pumpAndSettle();
    expect(find.text('Detalji izleta'), findsOneWidget);

    // Klik na "Rezerviši mesto"
    await tester.ensureVisible(find.text('Rezerviši mesto'));
    await tester.tap(find.text('Rezerviši mesto'));
    await tester.pumpAndSettle();
    expect(find.text('Rezervacija izleta'), findsOneWidget);
  });
}