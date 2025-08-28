import 'package:flutter_cloneinstareal/Screen/login_screen.dart';
import 'package:flutter_cloneinstareal/Screen/sign_up.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool a = true;
  void go() {
    setState(() {
      a = !a;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (a) {
      return LoginPage(go);
    } else {
      return SignUp(go);
    }
  }
}
