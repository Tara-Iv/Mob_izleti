import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/screens/admin/admin_bookings_screen.dart';
import 'package:easy_trip/screens/admin/admin_tours_screen.dart';
import 'package:easy_trip/screens/admin/admin_users_screen.dart';
import 'package:easy_trip/screens/auth/login.dart';
import 'package:easy_trip/screens/bookings_screen.dart';
import 'package:easy_trip/screens/inner_screen/edit_profile_screen.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/empty_state_widget.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final UserModel? user = userProvider.getUser;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Profil")),
        body: EmptyStateWidget(
          icon: Icons.person_outline,
          title: "Niste prijavljeni",
          subtitle: "Prijavite se na vaš nalog da biste rezervisali izlete.",
          buttonText: "Prijava",
          onPressed: () {
            Navigator.pushNamed(context, LoginScreen.routName);
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Profil")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
                        width: 3,
                      ),
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitlesTextWidget(label: user.name),
                        const SizedBox(height: 6),
                        SubtitleTextWidget(label: user.email, fontSize: 16),
                        if (user.isAdmin) ...[
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffdc3545),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              "Administrator",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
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
                  _menuTile(
                    icon: Icons.edit_outlined,
                    label: "Profil",
                    onTap: () {
                      Navigator.pushNamed(context, EditProfileScreen.routName);
                    },
                  ),
                  _menuTile(
                    icon: Icons.luggage_outlined,
                    label: "Moje rezervacije",
                    onTap: () {
                      Navigator.pushNamed(context, BookingsScreen.routName);
                    },
                  ),
                  const Divider(thickness: 1),
                  if (user.isAdmin) ...[
                    const SizedBox(height: 10),
                    const TitlesTextWidget(label: "Admin"),
                    const SizedBox(height: 10),
                    _menuTile(
                      icon: Icons.travel_explore,
                      label: "Izleti",
                      onTap: () {
                        Navigator.pushNamed(context, AdminToursScreen.routName);
                      },
                    ),
                    _menuTile(
                      icon: Icons.event_note_outlined,
                      label: "Rezervacije",
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AdminBookingsScreen.routName,
                        );
                      },
                    ),
                    _menuTile(
                      icon: Icons.people_outline,
                      label: "Korisnici",
                      onTap: () {
                        Navigator.pushNamed(context, AdminUsersScreen.routName);
                      },
                    ),
                    const Divider(thickness: 1),
                  ],
                ],
              ),
            ),
            Center(
              child: ElevatedButton.icon(
                onPressed: () async {
                  await MyAppFunctions.showErrorOrWarningDialog(
                    context: context,
                    subtitle: "Da li ste sigurni da želite da se odjavite?",
                    isError: false,
                    fct: () {
                      Provider.of<UserProvider>(
                        context,
                        listen: false,
                      ).logout();
                      Navigator.pushNamed(context, LoginScreen.routName);
                    },
                  );
                },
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

  Widget _menuTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.lightPrimary),
      title: SubtitleTextWidget(label: label),
      trailing: const Icon(Icons.arrow_forward_ios_rounded),
    );
  }
}