import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_cloneinstareal/data/model/usermode.dart';
import 'package:uuid/uuid.dart';

class Firestor {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance; // Burada Firestore'ı başlatmış olduk.
  final FirebaseAuth _auth = FirebaseAuth.instance; //

  Future<bool> Createuser({
    required String email,
    required String password,
    required String passwordConfirm,
    required String username,
    required String bio,
    required String profilePic,
  }) async {
    await _firestore.collection('users').doc(_auth.currentUser!.uid).set({
      'email': email,
      'password': password,
      'passwordConfirm': passwordConfirm,
      'username': username,
      'bio': bio,
      'profilePic': profilePic,
      'Followers': [],
      'Following': [],
      'Posts': [],
    });
    // Burada kullanıcının bilgilerini Firestore'a kaydediyoruz.
    return true;
  }

  Future<UserModel> getUser() async {
    try {
      final user =
          await _firestore
              .collection('users')
              .doc(_auth.currentUser!.uid)
              .get();
      final snapuser = user.data()!;
      return UserModel(
        email: snapuser['email'],
        username: snapuser['username'],
        bio: snapuser['bio'],
        profilePic: snapuser['profilePic'],
        followers: snapuser['Followers'],
        following: snapuser['Following'],
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message.toString());
    }
  }

  Future<bool> CreatePost({
    required String postImage,
    required String caption,
    required String location,
  }) async {
    var uid = Uuid().v4();
    DateTime data = new DateTime.now();
    UserModel user = await getUser();
    await _firestore.collection('posts').doc(uid).set({
      'postImage': postImage,
      'caption': caption,
      'location': location,
      'time': data,
      'uid': _auth.currentUser!.uid,
      'username': user.username,
      'profilePic': user.profilePic,
      'likes': [],
    });
    return true;
  }
}
