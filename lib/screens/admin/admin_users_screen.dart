import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/widgets/admin/admin_user_widget.dart';
import 'package:easy_trip/widgets/title_text.dart';

class AdminUsersScreen extends StatelessWidget {
  static const routName = "/AdminUsersScreen";
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<UserModel> users = Provider.of<UserProvider>(context).getUsers;

    return Scaffold(
      appBar: AppBar(title: const Text("Admin: Korisnici")),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 16, 15, 8),
            child: Row(
              children: [
                const Expanded(
                  child: TitlesTextWidget(
                    label: "Upravljanje korisnicima",
                    fontSize: 22,
                    maxLines: 2,
                    color: AppColors.lightDarkPrimary,
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: "Ukupno: ",
                    style: const TextStyle(color: AppColors.lightSubtitleColor),
                    children: [
                      TextSpan(
                        text: "${users.length}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const TextSpan(text: " korisnika"),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ...users.map((user) => AdminUserWidget(user: user)),
        ],
      ),
    );
  }
}