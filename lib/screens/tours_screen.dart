import 'package:flutter/material.dart';
import 'package:easy_trip/widgets/title_text.dart';

class ToursScreen extends StatelessWidget {
  const ToursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Izleti"),
      ),
      body: const Center(
        child: TitlesTextWidget(label: "Izleti Screen"),
      ),
    );
  }
}