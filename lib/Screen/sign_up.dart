import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cloneinstareal/data/firebase_auth.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUp extends StatefulWidget {
  SignUp(this.show, {super.key});
  final VoidCallback show;

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final email = TextEditingController();
  final password = TextEditingController();
  final bio = TextEditingController();
  File? _imagefile; // Declare the variable to store the selected image
  final retrypassword = TextEditingController();
  final username = TextEditingController();
  // ignore: non_constant_identifier_names
  FocusNode email_F = FocusNode();
  FocusNode username_F = FocusNode();
  // ignore: non_constant_identifier_names
  FocusNode password_F = FocusNode();
  FocusNode retrypassword_F = FocusNode();
  FocusNode bio_F = FocusNode();
  final profilePic = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(height: 20.h),
              Center(
                child: Image.asset(
                  'assets/images/logopng.png',
                  height: 175.h,
                  width: 175.w,
                ),
              ),
              Center(
                child: CircleAvatar(
                  backgroundColor: Colors.grey,
                  radius: 35.r,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
              ),
              SizedBox(height: 20.h),
              SignUpMethod(username, username_F, Icons.person, 'Username'),
              SizedBox(height: 20.h),
              SignUpMethod(email, email_F, Icons.email, 'Email'),
              SizedBox(height: 20.h),
              SignUpMethod(password, password_F, Icons.lock, 'Password'),
              SizedBox(height: 20.h),
              SignUpMethod(
                retrypassword,
                retrypassword_F,
                Icons.lock,
                'Re-Enter Password',
              ),
              SizedBox(height: 20.h),
              SignUpMethod(bio, bio_F, Icons.edit_note, 'Bio'),
              SizedBox(height: 20.h),
              SignUpButtonContainer(),
              SizedBox(height: 20.h),
              SignUpButtonWithLoginPageText(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget SignUpMethod(
    TextEditingController controller,
    FocusNode focusNode,
    IconData icon,
    String hintText,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(),
          prefixIcon: Icon(icon),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 15.w,
            vertical: 15.r,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: Colors.grey, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.r),
            borderSide: BorderSide(color: Colors.black, width: 1),
          ),
        ), // Username icon
      ),
    );
  }

  Widget SignUpButtonWithLoginPageText() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Did you have an account?',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 14, // Slightly smaller font
            ),
          ),
          SizedBox(width: 5),
          GestureDetector(
            onTap: widget.show,
            child: Text(
              'Sign In',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 14, // Slightly smaller font
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget SignUpButtonContainer() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w),
      child: InkWell(
        onTap: () async {
          try {
            await Authentication().Signup(
              email: email.text,
              password: password.text,
              retrypassword: retrypassword.text,
              username: username.text,
              bio: bio.text,
              profilePic: _imagefile ?? File(''), // Use the selected image file
            );
          } on Exception {}
          (e) {
            print(e.tostring());
          };
        },
        child: Container(
          width: double.infinity,
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(2.r),
          ),
          child: Text(
            'Sign Up',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16, // Slightly smaller font
            ),
          ),
        ),
      ),
    );
  }
}
