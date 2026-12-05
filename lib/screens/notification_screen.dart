import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<Map<String, String>> notifications = const [
    {
      'name': 'Cyrus Robles',
      'post': 'New Post',
      'description': 'Shared a new photo.',
      'imageUrl': 'https://picsum.photos/100',
    },
    {
      'name': 'Roben Juanatas',
      'post': 'Liked your post',
      'description': 'Liked your recent update.',
    },
    {
      'name': 'Alex Santos',
      'post': 'New Comment',
      'description': 'Great post!',
    },
    {
      'name': 'Maria Reyes',
      'post': 'New Post',
      'description': 'Shared a new status.',
    },
    {
      'name': 'John Cruz',
      'post': 'Liked your photo',
      'description': 'Liked your photo.',
    },
    {
      'name': 'Angela Garcia',
      'post': 'New Comment',
      'description': 'Nice picture!',
    },
    {
      'name': 'Mark Dela Cruz',
      'post': 'New Post',
      'description': 'Shared an update.',
    },
    {
      'name': 'Sofia Lopez',
      'post': 'Friend Request',
      'description': 'Sent you a friend request.',
    },
    {
      'name': 'Daniel Flores',
      'post': 'Liked your post',
      'description': 'Liked your post.',
    },
    {'name': 'Ella Mendoza', 'post': 'New Comment', 'description': 'Amazing!'},
    {
      'name': 'Joshua Rivera',
      'post': 'New Post',
      'description': 'Shared a new photo.',
    },
    {
      'name': 'Nicole Torres',
      'post': 'Liked your photo',
      'description': 'Liked your photo.',
    },
    {
      'name': 'Gabriel Ramos',
      'post': 'New Comment',
      'description': 'Looking good!',
    },
    {
      'name': 'Isabella Diaz',
      'post': 'Friend Request',
      'description': 'Sent you a friend request.',
    },
    {
      'name': 'Nathan Castillo',
      'post': 'New Post',
      'description': 'Shared a new status.',
    },
    {
      'name': 'Chloe Aquino',
      'post': 'Liked your post',
      'description': 'Liked your update.',
    },
    {
      'name': 'Ethan Villanueva',
      'post': 'New Comment',
      'description': 'Congratulations!',
    },
    {
      'name': 'Mia Fernandez',
      'post': 'New Post',
      'description': 'Shared a memory.',
    },
    {
      'name': 'Liam Bautista',
      'post': 'Liked your photo',
      'description': 'Liked your recent photo.',
    },
    {
      'name': 'Ava Morales',
      'post': 'New Comment',
      'description': 'Keep it up!',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];

          return CustomInfo(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            imageUrl: item['imageUrl'],
            imageAsset: item['imageAsset'],
          );
        },
      ),
    );
  }
}
