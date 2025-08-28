import 'package:flutter/material.dart';
import 'package:flutter_cloneinstareal/util/cached_%C4%B1mage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Postmain extends StatefulWidget {
  final snapshot;
  const Postmain(this.snapshot, {super.key});

  @override
  State<Postmain> createState() => _PostmainState();
}

class _PostmainState extends State<Postmain> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 375.w,
          height: 54.h,
          color: Colors.white,
          child: Center(
            child: ListTile(
              leading: ClipOval(
                child: SizedBox(
                  width: 35.w,
                  height: 35.h,
                  child: CachedImage(widget.snapshot['profileImage']),
                ),
              ),
              title: Text(
                widget.snapshot['username'],
                style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                widget.snapshot['location'],
                style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w500),
              ),
              trailing: Icon(Icons.more_horiz),
            ),
          ),
        ),
        SizedBox(height: 10.w),
        Container(
          width: 375.w,
          height: 375.h,
          child: CachedImage(widget.snapshot['postImage']),
        ),
        Container(
          width: 375.w,
          color: Colors.white,
          child: Column(
            children: [
              SizedBox(height: 14.h),
              Row(
                children: [
                  SizedBox(width: 14.w),
                  Icon(Icons.favorite_border_outlined, size: 25.w),
                  SizedBox(width: 17.w),
                  Icon(Icons.chat_bubble_outline_rounded, size: 25.w),
                  SizedBox(width: 17.w),
                  Icon(Icons.send_outlined),
                  Spacer(),

                  SizedBox(width: 25.w),
                  Padding(
                    padding: EdgeInsets.only(right: 15.w),
                    child: Icon(Icons.bookmark_border_outlined, size: 25.w),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  children: [
                    SizedBox(height: 10.h),
                    Text(
                      'Username',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      widget.snapshot['caption'],
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ],
    );
  }
}
