import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Moj profil"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Visibility(
              visible: false,
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: TitlesTextWidget(
                    label: "Prijavite se da biste rezervisali izlete"),
              ),
            ),
            Visibility(
              visible: true,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.lightPrimary,
                        border: Border.all(
                            color: Theme.of(context).colorScheme.surface,
                            width: 3),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitlesTextWidget(label: "Tara Ivosevic"),
                        SizedBox(height: 6),
                        SubtitleTextWidget(
                          label: "tara@gmail.com",
                          fontSize: 16,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TitlesTextWidget(label: "Opšte"),
                  const SizedBox(height: 10),
                  ListTile(
                    onTap: () {},
                    leading: const Icon(Icons.luggage_outlined,
                        color: AppColors.lightPrimary),
                    title: const SubtitleTextWidget(label: "Moje rezervacije"),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: const Icon(Icons.edit_outlined,
                        color: AppColors.lightPrimary),
                    title: const SubtitleTextWidget(label: "Izmeni profil"),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: const Icon(Icons.info_outline,
                        color: AppColors.lightPrimary),
                    title: const SubtitleTextWidget(label: "O nama"),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded),
                  ),
                  const Divider(thickness: 1),
                ],
              ),
            ),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout),
                label: const Text("Odjava"),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}