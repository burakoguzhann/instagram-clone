import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cloneinstareal/widgets/postmain.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Homepagee extends StatefulWidget {
  const Homepagee({super.key});

  @override
  State<Homepagee> createState() => _HomepageeState();
}

class _HomepageeState extends State<Homepagee> {
  FirebaseAuth _auth = FirebaseAuth.instance;
  FirebaseFirestore _firebasefirestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        title: SizedBox(
          width: 105.w,
          height: 228.h,
          child: Image.asset('assets/images/logopng.png'),
        ),
        leading: Icon(Icons.camera_alt_outlined),
        actions: [Icon(Icons.send), SizedBox(width: 5.w), Icon(Icons.message)],
      ),

      body: CustomScrollView(
        slivers: [
          StreamBuilder(
            stream:
                _firebasefirestore
                    .collection('posts')
                    .orderBy('time', descending: true)
                    .snapshots(),
            builder: (context, snapshot) {
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (!snapshot.hasData) {
                      return Center(
                        child: CircularProgressIndicator(color: Colors.black),
                      );
                    }
                    return Postmain(snapshot.data!.docs[index].data());
                  },
                  childCount:
                      snapshot.data == null ? 0 : snapshot.data!.docs.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
