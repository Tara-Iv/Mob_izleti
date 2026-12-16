import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/screens/admin/admin_tour_edit_screen.dart';
import 'package:easy_trip/widgets/admin/admin_tour_widget.dart';
import 'package:easy_trip/widgets/title_text.dart';

class AdminToursScreen extends StatelessWidget {
  static const routName = "/AdminToursScreen";
  const AdminToursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<TourModel> tours = Provider.of<ToursProvider>(context).getTours;

    return Scaffold(
      appBar: AppBar(title: const Text("Admin: Izleti")),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 16, 15, 8),
            child: Row(
              children: [
                const Expanded(
                  child: TitlesTextWidget(
                    label: "Upravljanje izletima",
                    fontSize: 22,
                    maxLines: 2,
                    color: AppColors.lightDarkPrimary,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, AdminTourEditScreen.routName);
                  },
                  icon: const Icon(Icons.add),
                  label: const Text("Dodaj izlet"),
                ),
              ],
            ),
          ),
          ...tours.map(
            (tour) => AdminTourWidget(key: ValueKey(tour.id), tour: tour),
          ),
        ],
      ),
    );
  }
}