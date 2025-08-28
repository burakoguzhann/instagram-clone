import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CachedImage extends StatelessWidget {
  final String? imageUrl;
  const CachedImage(this.imageUrl, {super.key});

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return Container(
        color: Colors.grey[200],
        child: Icon(Icons.image_not_supported, color: Colors.grey[400]),
      );
    }

    return CachedNetworkImage(
      fit: BoxFit.cover,
      imageUrl: imageUrl!,
      progressIndicatorBuilder: (context, url, progress) {
        return Container(
          alignment: Alignment.center,
          child: CircularProgressIndicator(
            value: progress.progress,
            color: Colors.black,
          ),
        );
      },
      errorWidget:
          (context, url, error) => Container(
            color: Colors.grey[200],
            child: Icon(Icons.error_outline, color: Colors.red),
          ),
    );
  }
}
