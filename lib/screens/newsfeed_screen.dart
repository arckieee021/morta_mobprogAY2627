
import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: FB_PRIMARY,
        title: const Text(
          'Newsfeed',
          style: TextStyle(color: Colors.white),
        ),
        actions: const [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: const [
          NewsfeedCard(
            name: 'Marvish Jerrime Morta',
            post: 'Enjoying my day! Have a great day, everyone!',
            likes: 120,
            comments: 25,
          ),
          NewsfeedCard(
            name: 'Flutter Community',
            post: 'Building something amazing with Flutter!',
            imageUrl:
                'https://picsum.photos/600/400',
            likes: 250,
            comments: 48,
          ),
          NewsfeedCard(
            name: 'John Doe',
            post: 'Keep learning and keep growing!',
            likes: 89,
            comments: 12,
          ),
        ],
      ),
    );
  }
}
