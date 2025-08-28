import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  String email;
  String username;
  String bio;
  String profilePic;
  List followers;
  List following;
  UserModel({
    required this.email,
    required this.username,
    required this.bio,
    required this.profilePic,
    required this.followers,
    required this.following,
  });
}
