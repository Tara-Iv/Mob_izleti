import 'package:flutter/material.dart';
import 'package:easy_trip/consts/validator.dart';
import 'package:easy_trip/screens/auth/register.dart';
import 'package:easy_trip/screens/root_screen.dart';
import 'package:easy_trip/widgets/auth/auth_background_widget.dart';
import 'package:easy_trip/widgets/auth/auth_button_widget.dart';
import 'package:easy_trip/widgets/auth/auth_input_widget.dart';

class LoginScreen extends StatefulWidget {
  static const routName = "/LoginScreen";
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final FocusNode _emailFocusNode;
  late final FocusNode _passwordFocusNode;
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loginFct() async {
    final isValid = _formkey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (!isValid) return;
    // Za sada samo prelazimo na početni ekran; prava prijava dolazi sa backendom.
    Navigator.of(context)
        .pushNamedAndRemoveUntil(RootScreen.routeName, (route) => false);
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
          title: "Dobrodošli",
          subtitle: "Prijavite se na vaš nalog",
          child: Form(
            key: _formkey,
            child: Column(
              children: [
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
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (value) async {
                    await _loginFct();
                  },
                  validator: (value) {
                    return MyValidators.passwordValidator(value);
                  },
                ),
                const SizedBox(height: 24),
                AuthButtonWidget(
                  label: "Prijavi se",
                  onPressed: () async {
                    await _loginFct();
                  },
                ),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      "Nemate nalog? ",
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context)
                            .pushReplacementNamed(RegisterScreen.routName);
                      },
                      child: const Text(
                        "Registrujte se",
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