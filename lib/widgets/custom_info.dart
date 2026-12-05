import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.imageAsset,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final String? imageAsset;

  Widget imagePlaceholder() {
    return CircleAvatar(
      radius: 25.r,
      backgroundColor: Colors.grey.shade200,
      child: Icon(Icons.person, size: 30.sp, color: Colors.grey),
    );
  }

  Widget buildProfileImage() {
    if (imageAsset != null && imageAsset!.isNotEmpty) {
      return ClipOval(
        child: Image.asset(
          imageAsset!,
          width: 50.r,
          height: 50.r,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return imagePlaceholder();
          },
        ),
      );
    }

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          imageUrl!,
          width: 50.r,
          height: 50.r,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return imagePlaceholder();
          },
        ),
      );
    }

    return imagePlaceholder();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          buildProfileImage(),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 20.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 13.sp,
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
