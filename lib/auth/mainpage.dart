import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cloneinstareal/Screen/homepage.dart';
import 'package:flutter_cloneinstareal/Screen/postscreen.dart';
import 'package:flutter_cloneinstareal/Screen/profilescreen.dart';
import 'package:flutter_cloneinstareal/auth/auth_screen.dart';
import 'package:flutter_cloneinstareal/widgets/navigation.dart';

class mainPagee extends StatelessWidget {
  const mainPagee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Navigations_Screen();
          } else {
            return AuthScreen();
          }
        },
      ),
    );
  }
}
