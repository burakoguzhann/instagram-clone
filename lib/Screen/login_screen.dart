import 'package:flutter/material.dart';

import 'package:flutter_cloneinstareal/data/firebase_auth.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatefulWidget {
  LoginPage(this.show, {super.key});
  final VoidCallback show;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();
  // ignore: non_constant_identifier_names
  FocusNode email_F = FocusNode();
  // ignore: non_constant_identifier_names
  FocusNode password_F = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(width: 96.w, height: 100.h),
              Center(
                child: Image.asset(
                  'assets/images/logopng.png',
                  height: 175.h,
                  width: 175.w,
                ),
              ),
              SizedBox(height: 20.h),
              NewLoginText(email, email_F, Icons.email, 'Email'),
              SizedBox(height: 20.h),
              NewLoginText(password, password_F, Icons.lock, 'Password'),
              SizedBox(height: 20.h),
              Forgot(),
              SizedBox(height: 85.h),
              LoginButton(),
              SizedBox(height: 20.h),
              SignUpButtonWithLoginPage(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget SignUpButtonWithLoginPage() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Don\'t have an account?',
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
              'Sign Up',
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

  Widget LoginButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: InkWell(
        onTap: () async {
          await Authentication().Login(
            email: email.text,
            password: password.text,
          );
        },
        child: Container(
          width: double.infinity,
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Login',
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

  Widget Forgot() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Text(
        'Forgot Password?',
        style: TextStyle(
          color: Colors.blue,
          fontWeight: FontWeight.bold,
          fontSize: 14, // Slightly smaller font
        ),
      ),
    );
  }

  Widget NewLoginText(
    TextEditingController controller,
    FocusNode focusNode,
    IconData icon,
    String type,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Container(
        height: 54.h,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.r)),

        child: TextField(
          style: TextStyle(color: Colors.black, fontSize: 15.sp),
          controller: controller,
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: type,
            prefixIcon: Icon(icon),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 15.w,
              vertical: 15.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.r),
              borderSide: BorderSide(color: Colors.grey, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5.r),
              borderSide: BorderSide(color: Colors.blue, width: 1),
            ),
          ),
        ),
      ),
    );
  }
}
