import 'package:flutter/material.dart';

import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.name,
    required this.post,
    this.date = '',
    this.imageUrl,
    this.imageAsset,
    this.avatarUrl,
    this.avatarAsset,
    this.likes = 0,
    this.comments = 0,
  });

  final String name;
  final String post;
  final String date;
  final String? imageUrl;
  final String? imageAsset;
  final String? avatarUrl;
  final String? avatarAsset;
  final int likes;
  final int comments;

  Widget imagePlaceholder() {
    return Container(
      height: 200,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(Icons.image, size: 60, color: Colors.grey),
    );
  }

  Widget buildPostImage() {
    if (imageAsset != null && imageAsset!.isNotEmpty) {
      return Image.asset(
        imageAsset!,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return imagePlaceholder();
        },
      );
    }

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return Image.network(
        imageUrl!,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return imagePlaceholder();
        },
      );
    }

    return imagePlaceholder();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: fbPrimary,
              backgroundImage: avatarAsset != null && avatarAsset!.isNotEmpty
                  ? AssetImage(avatarAsset!)
                  : avatarUrl != null && avatarUrl!.isNotEmpty
                  ? NetworkImage(avatarUrl!)
                  : null,
              child:
                  (avatarAsset == null || avatarAsset!.isEmpty) &&
                      (avatarUrl == null || avatarUrl!.isEmpty)
                  ? const Icon(Icons.person, color: Colors.white)
                  : null,
            ),
            title: CustomText(
              text: name,
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
            subtitle: Text(date),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: Text(post),
          ),
          buildPostImage(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('$likes Likes'), Text('$comments Comments')],
            ),
          ),
          const Divider(height: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.thumb_up_alt_outlined),
                label: const Text('Like'),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.comment_outlined),
                label: const Text('Comment'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
