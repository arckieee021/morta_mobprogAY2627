import 'package:flutter/material.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  const NewsfeedCard({
    super.key,
    required this.name,
    required this.post,
    this.imageUrl,
    this.avatarUrl,
    this.likes = 0,
    this.comments = 0,
  });

  final String name;
  final String post;
  final String? imageUrl;
  final String? avatarUrl;
  final int likes;
  final int comments;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      color: FB_TEXT_COLOR_WHITE,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: avatarUrl != null
                      ? NetworkImage(avatarUrl!)
                      : null,
                  child: avatarUrl == null ? const Icon(Icons.person) : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomText(
                    text: name,
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            const SizedBox(height: 12),
            CustomText(text: post, fontSize: 14, color: Colors.black),
            const SizedBox(height: 12),

            if (imageUrl != null && imageUrl!.isNotEmpty)
              Image.network(
                imageUrl!,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _imagePlaceholder(),
              )
            else
              _imagePlaceholder(),

            const SizedBox(height: 12),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _actionButton(Icons.thumb_up_alt_outlined, 'Like', likes),
                _actionButton(Icons.comment_outlined, 'Comment', comments),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 180,
      color: Colors.grey.shade200,
      child: const Center(
        child: Icon(Icons.image, size: 50, color: Colors.grey),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, int count) {
    return Row(
      children: [
        Icon(icon, color: FB_PRIMARY, size: 20),
        const SizedBox(width: 5),
        Text('$label ($count)'),
      ],
    );
  }
}
