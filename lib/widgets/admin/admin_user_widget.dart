import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/screens/admin/admin_user_edit_screen.dart';
import 'package:easy_trip/services/my_app_functions.dart';

class AdminUserWidget extends StatelessWidget {
  const AdminUserWidget({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.lightCardColor,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppColors.lightPrimary, AppColors.lightAccent],
                ),
              ),
              child: const Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    user.email,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.lightSubtitleColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      user.isAdmin
                          ? _badge("Administrator", const Color(0xffdc3545))
                          : _badge("Korisnik", const Color(0xff6c757d)),
                      _badge("Aktivan", const Color(0xff198754)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xffcc9a06),
                    side: const BorderSide(color: Color(0xffffc107)),
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AdminUserEditScreen.routName,
                      arguments: user.id,
                    );
                  },
                  child: const Icon(Icons.edit, size: 18),
                ),
                const SizedBox(height: 6),
                // Administrator ne može da se obriše 
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xffdc3545),
                    side: BorderSide(
                      color: user.isAdmin
                          ? Colors.black12
                          : const Color(0xffdc3545),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: user.isAdmin
                      ? null
                      : () async {
                          await MyAppFunctions.showErrorOrWarningDialog(
                            context: context,
                            subtitle: "Da li ste sigurni da želite da obrišete ovog korisnika?",
                            isError: false,
                            confirmText: "Da, obriši",
                            cancelText: "Odustani",
                            fct: () {
                              final String? error = Provider.of<UserProvider>(
                                context,
                                listen: false,
                              ).deleteUser(userId: user.id);
                              MyAppFunctions.showSnackBar(
                                context: context,
                                message: error ?? "Korisnik je obrisan.",
                                isError: error != null,
                              );
                            },
                          );
                        },
                  child: const Icon(Icons.delete, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}