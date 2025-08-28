import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_cloneinstareal/data/firestor.dart';

class Authentication {
  FirebaseAuth _auth = FirebaseAuth.instance;
  Future<void> Login({required String email, required String password}) async {
    try {
      if (email.isNotEmpty && password.isNotEmpty) {
        await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
        );
        return;
      } else {
        throw Exception('Boş alanları doldurun');
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message.toString());
    }
  }

  Future<void> Signup({
    required String email,
    required String password,
    required String retrypassword,
    required String username,
    required String bio,
    required File profilePic,
  }) async {
    try {
      if (email.isNotEmpty &&
          password.isNotEmpty &&
          username.isNotEmpty &&
          bio.isNotEmpty &&
          retrypassword.isNotEmpty) {
        if (password == retrypassword) {
          await _auth
              .createUserWithEmailAndPassword(
                email: email.trim(),
                password: password.trim(),
              )
              .then((value) {
                // Save user data to Firestore or Realtime Database
              });

          // Dosya yüklemek için yani fotoğraf için storageMethod'u kullanabilirsiniz.

          await Firestor().Createuser(
            email: email,
            password: password,
            passwordConfirm: retrypassword,
            username: username,
            bio: bio,
            profilePic: null.toString(),
          );
          // Kullanıcı bilgilerini Firestore'a kaydetmek için Firestor sınıfını kullanıyoruz.
          return;
        } else {
          throw Exception('Parolalar eşleşmiyor');
        }
      } else {
        throw Exception('Boş alanları doldurun');
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message.toString());
    }
  }
}
