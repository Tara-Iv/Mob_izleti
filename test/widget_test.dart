import 'package:flutter_test/flutter_test.dart';
import 'package:easy_trip/main.dart';

void main() {
  testWidgets('Aplikacija se pokreće i prikazuje donju navigaciju',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Početna'), findsOneWidget);
    expect(find.text('Izleti'), findsWidgets);
    expect(find.text('Rezervacije'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });
}