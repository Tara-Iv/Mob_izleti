import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/validator.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';

class EditProfileScreen extends StatefulWidget {
  static const routName = "/EditProfileScreen";
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController,
      _emailController,
      _passwordController,
      _repeatPasswordController;
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    final UserModel? user = Provider.of<UserProvider>(
      context,
      listen: false,
    ).getUser;
    _nameController = TextEditingController(text: user?.name ?? "");
    _emailController = TextEditingController(text: user?.email ?? "");
    _passwordController = TextEditingController();
    _repeatPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    super.dispose();
  }

  Future<void> _saveFct() async {
    final isValid = _formkey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (!isValid) return;
    final String? error = Provider.of<UserProvider>(context, listen: false)
        .updateProfile(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        );
    if (error != null) {
      await MyAppFunctions.showErrorOrWarningDialog(
        context: context,
        subtitle: error,
        fct: () {},
      );
      return;
    }
    _passwordController.clear();
    _repeatPasswordController.clear();
    await MyAppFunctions.showSuccessDialog(
      context: context,
      subtitle: "Profil uspešno ažuriran.",
      fct: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Moj profil")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            color: AppColors.lightCardColor,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              AppColors.lightPrimary,
                              AppColors.lightAccent,
                            ],
                          ),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 34,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Center(
                      child: TitlesTextWidget(
                        label: "Moj profil",
                        fontSize: 24,
                        color: AppColors.lightDarkPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Center(
                      child: SubtitleTextWidget(
                        label: "Ažurirajte vaše podatke",
                        fontSize: 15,
                        color: AppColors.lightSubtitleColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _label(Icons.person, "Ime i prezime"),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: "Unesite ime i prezime",
                      ),
                      validator: (value) {
                        return MyValidators.displayNamevalidator(value);
                      },
                    ),
                    const SizedBox(height: 16),
                    _label(Icons.email, "Email adresa"),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: "Unesite email",
                      ),
                      validator: (value) {
                        return MyValidators.emailValidator(value);
                      },
                    ),
                    const SizedBox(height: 16),
                    _label(Icons.lock, "Nova lozinka"),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        hintText: "Unesite novu lozinku",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return null;
                        return MyValidators.passwordValidator(value);
                      },
                    ),
                    const SizedBox(height: 16),
                    _label(Icons.lock, "Potvrdite lozinku"),
                    TextFormField(
                      controller: _repeatPasswordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        hintText: "Ponovite lozinku",
                      ),
                      validator: (value) {
                        return MyValidators.repeatPasswordValidator(
                          value: value,
                          password: _passwordController.text,
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          await _saveFct();
                        },
                        child: const Text("Sačuvaj izmene"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.lightPrimary),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}