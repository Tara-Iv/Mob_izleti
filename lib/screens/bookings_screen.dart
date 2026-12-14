import 'package:flutter/material.dart';
import 'package:easy_trip/widgets/empty_state_widget.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Moje rezervacije"),
      ),
      body: EmptyStateWidget(
        icon: Icons.luggage_outlined,
        title: "Još nemate rezervacija",
        subtitle:
            "Pogledajte našu ponudu i rezervišite svoju sledeću avanturu.",
        buttonText: "Pogledaj izlete",
        onPressed: () {},
      ),
    );
  }
}