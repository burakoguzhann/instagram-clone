import 'package:flutter/material.dart';
import 'package:flutter_cloneinstareal/Screen/add_post_screen.dart';

class Postscreen extends StatefulWidget {
  const Postscreen({super.key});

  @override
  State<Postscreen> createState() => _PostscreenState();
}

class _PostscreenState extends State<Postscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: AddPostScreen());
  }
}
