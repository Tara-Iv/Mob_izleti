import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/validator.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/title_text.dart';

class AdminUserEditScreen extends StatefulWidget {
  static const routName = "/AdminUserEditScreen";
  const AdminUserEditScreen({super.key});

  @override
  State<AdminUserEditScreen> createState() => _AdminUserEditScreenState();
}

class _AdminUserEditScreenState extends State<AdminUserEditScreen> {
  late final TextEditingController _nameController, _emailController;
  final _formkey = GlobalKey<FormState>();
  bool _isAdmin = false;
  late String _userId;
  bool _isInit = true;

  @override
  void initState() {
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      _userId = ModalRoute.of(context)!.settings.arguments as String;
      final UserModel? user = Provider.of<UserProvider>(
        context,
        listen: false,
      ).findByUserId(_userId);
      if (user != null) {
        _nameController.text = user.name;
        _emailController.text = user.email;
        _isAdmin = user.isAdmin;
      }
      _isInit = false;
    }
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _saveFct() async {
    final isValid = _formkey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (!isValid) return;
    final String? error = Provider.of<UserProvider>(context, listen: false)
        .updateUser(
          userId: _userId,
          name: _nameController.text,
          email: _emailController.text,
          isAdmin: _isAdmin,
        );
    if (error != null) {
      await MyAppFunctions.showErrorOrWarningDialog(
        context: context,
        subtitle: error,
        fct: () {},
      );
      return;
    }
    MyAppFunctions.showSnackBar(
      context: context,
      message: "Korisnik uspešno ažuriran.",
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Admin: Korisnici")),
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
                    const Center(
                      child: TitlesTextWidget(
                        label: "Izmeni korisnika",
                        fontSize: 24,
                        color: AppColors.lightDarkPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "Ime i prezime",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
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
                    const Text(
                      "Email adresa",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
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
                    const SizedBox(height: 8),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: const Text("Administrator"),
                      value: _isAdmin,
                      onChanged: (value) {
                        setState(() => _isAdmin = value ?? false);
                      },
                    ),
                    const SizedBox(height: 16),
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
}