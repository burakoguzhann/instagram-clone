import 'package:flutter/material.dart';
import 'package:flutter_cloneinstareal/data/firestor.dart';
import 'package:flutter_cloneinstareal/data/storage.dart';
import 'dart:io';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddPostScreenText extends StatefulWidget {
  File _file;
  AddPostScreenText(this._file, {super.key});

  @override
  State<AddPostScreenText> createState() => _AddPostScreenTextState();
}

class _AddPostScreenTextState extends State<AddPostScreenText> {
  final caption = TextEditingController();
  final location = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Yeni Gönderi'),
        centerTitle: false,
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: GestureDetector(
              onTap: () async {
                setState(() {
                  isLoading = true;
                });
                String post_url = await StorageMethod().uploadImageToStorage(
                  'name',
                  widget._file,
                );
                await Firestor().CreatePost(
                  postImage: post_url,
                  caption: caption.text,
                  location: location.text,
                );
                Navigator.of(context).pop();
              },
              child: Text(
                'Paylaş',
                style: TextStyle(color: Colors.blue.shade200, fontSize: 15.sp),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child:
            isLoading
                ? Center(child: CircularProgressIndicator(color: Colors.black))
                : Padding(
                  padding: EdgeInsets.only(top: 10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 5.h,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 65.w,
                              height: 65.h,
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                image: DecorationImage(
                                  image: FileImage(widget._file),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            SizedBox(
                              width: 280.w,
                              height: 60.w,
                              child: TextField(
                                controller: caption,
                                decoration: InputDecoration(
                                  hintText: 'Bir açıklama yazın',
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 5.h,
                        ),
                        child: SizedBox(
                          width: 280.w,
                          height: 60.w,
                          child: TextField(
                            controller: location,
                            decoration: InputDecoration(
                              hintText: 'Bir konum giriniz',
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}
