import 'package:flutter/material.dart';
import 'package:easy_trip/consts/validator.dart';
import 'package:easy_trip/screens/auth/login.dart';
import 'package:easy_trip/screens/root_screen.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/auth/auth_background_widget.dart';
import 'package:easy_trip/widgets/auth/auth_button_widget.dart';
import 'package:easy_trip/widgets/auth/auth_input_widget.dart';

class RegisterScreen extends StatefulWidget {
  static const routName = "/RegisterScreen";
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController _nameController,
      _emailController,
      _passwordController,
      _repeatPasswordController;
  late final FocusNode _nameFocusNode,
      _emailFocusNode,
      _passwordFocusNode,
      _repeatPasswordFocusNode;
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _repeatPasswordController = TextEditingController();
    _nameFocusNode = FocusNode();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    _repeatPasswordFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _repeatPasswordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _registerFct() async {
    final isValid = _formkey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (!isValid) return;
    // Za sada samo poruka; pravi nalog pravimo kad povežemo backend.
    await MyAppFunctions.showSuccessDialog(
      context: context,
      subtitle: "Nalog je uspešno napravljen!",
      fct: () {
        Navigator.of(context)
            .pushNamedAndRemoveUntil(RootScreen.routeName, (route) => false);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: AuthBackgroundWidget(
          title: "Registracija",
          subtitle: "Kreirajte vaš novi nalog",
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                AuthInputWidget(
                  controller: _nameController,
                  focusNode: _nameFocusNode,
                  hintText: "Ime i prezime",
                  icon: Icons.person,
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (value) {
                    FocusScope.of(context).requestFocus(_emailFocusNode);
                  },
                  validator: (value) {
                    return MyValidators.displayNamevalidator(value);
                  },
                ),
                const SizedBox(height: 16),
                AuthInputWidget(
                  controller: _emailController,
                  focusNode: _emailFocusNode,
                  hintText: "Email adresa",
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (value) {
                    FocusScope.of(context).requestFocus(_passwordFocusNode);
                  },
                  validator: (value) {
                    return MyValidators.emailValidator(value);
                  },
                ),
                const SizedBox(height: 16),
                AuthInputWidget(
                  controller: _passwordController,
                  focusNode: _passwordFocusNode,
                  hintText: "Lozinka",
                  icon: Icons.lock,
                  obscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (value) {
                    FocusScope.of(context)
                        .requestFocus(_repeatPasswordFocusNode);
                  },
                  validator: (value) {
                    return MyValidators.passwordValidator(value);
                  },
                ),
                const SizedBox(height: 16),
                AuthInputWidget(
                  controller: _repeatPasswordController,
                  focusNode: _repeatPasswordFocusNode,
                  hintText: "Potvrdite lozinku",
                  icon: Icons.lock,
                  obscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (value) async {
                    await _registerFct();
                  },
                  validator: (value) {
                    return MyValidators.repeatPasswordValidator(
                      value: value,
                      password: _passwordController.text,
                    );
                  },
                ),
                const SizedBox(height: 24),
                AuthButtonWidget(
                  label: "Registruj se",
                  onPressed: () async {
                    await _registerFct();
                  },
                ),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      "Već imate nalog? ",
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context)
                            .pushReplacementNamed(LoginScreen.routName);
                      },
                      child: const Text(
                        "Prijavite se",
                        style: TextStyle(
                          color: Color(0xff63b3ed),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}