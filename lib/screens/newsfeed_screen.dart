import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  final List<Map<String, dynamic>> posts = const [
    {
      'name': 'Marvish Jerrime',
      'post': 'Enjoying my day! Keep smiling.',
      'date': 'December 1, 2026',
      'likes': 25,
      'comments': 5,
      'imageUrl': null,
    },
    {
      'name': 'Cyrus Robles',
      'post': 'A new day, a new opportunity!',
      'date': 'December 2, 2026',
      'likes': 42,
      'comments': 8,
      'imageUrl': 'https://picsum.photos/id/1011/600/400',
    },
    {
      'name': 'Roben Juanatas',
      'post': 'Keep learning and keep growing.',
      'date': 'December 3, 2026',
      'likes': 18,
      'comments': 3,
      'imageUrl': null,
    },
    {
      'name': 'Maria Reyes',
      'post': 'Beautiful moments are worth remembering.',
      'date': 'December 3, 2026',
      'likes': 56,
      'comments': 12,
      'imageUrl': 'https://picsum.photos/id/1015/600/400',
    },
    {
      'name': 'John Cruz',
      'post': 'Weekend adventure with friends!',
      'date': 'December 4, 2026',
      'likes': 31,
      'comments': 6,
      'imageUrl': 'https://picsum.photos/id/1016/600/400',
    },
    {
      'name': 'Angela Garcia',
      'post': 'Believe in yourself and your dreams.',
      'date': 'December 4, 2026',
      'likes': 67,
      'comments': 15,
      'imageUrl': null,
    },
    {
      'name': 'Mark Dela Cruz',
      'post': 'Small progress is still progress.',
      'date': 'December 4, 2026',
      'likes': 22,
      'comments': 4,
      'imageUrl': 'https://picsum.photos/id/1025/600/400',
    },
    {
      'name': 'Sofia Lopez',
      'post': 'Making memories that last forever.',
      'date': 'December 5, 2026',
      'likes': 89,
      'comments': 20,
      'imageUrl': null,
    },
    {
      'name': 'Daniel Flores',
      'post': 'Stay positive and enjoy the journey.',
      'date': 'December 5, 2026',
      'likes': 35,
      'comments': 7,
      'imageUrl': 'https://picsum.photos/id/1035/600/400',
    },
    {
      'name': 'Ella Mendoza',
      'post': 'Grateful for another wonderful day!',
      'date': 'December 5, 2026',
      'likes': 74,
      'comments': 16,
      'imageUrl': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        return PostCard(
  name: post['name'],
  post: post['post'],
  date: post['date'],
  likes: post['likes'],
  comments: post['comments'],
  imageUrl: post['imageUrl'],
  imageAsset: post['imageAsset'],
  avatarUrl: post['avatarUrl'],
  avatarAsset: post['avatarAsset'],
);
      },
    );
  }
}
