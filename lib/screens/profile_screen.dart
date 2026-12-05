import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int followers = 1250;
  int following = 350;

  final List<Map<String, dynamic>> profilePosts = [
    {
      'name': 'Marvish Jerrime',
      'post': 'Welcome to my Vibely profile! Sharing moments and memories.',
      'date': 'December 5, 2026',
      'likes': 35,
      'comments': 8,
      'imageUrl': null,
    },
    {
      'name': 'Marvish Jerrime',
      'post': 'Keep learning, keep growing, and never stop improving!',
      'date': 'December 4, 2026',
      'likes': 52,
      'comments': 12,
      'imageUrl': 'https://picsum.photos/id/1011/600/400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          // Profile Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: fbPrimary,
                  child: Icon(Icons.person, size: 60, color: Colors.white),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Marvish Jerrime',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),

                // Followers and Following
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          '$followers',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const Text('Followers'),
                      ],
                    ),
                    const SizedBox(width: 40),
                    Column(
                      children: [
                        Text(
                          '$following',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const Text('Following'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Profile Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomButton(
                      text: 'Edit Profile',
                      icon: Icons.edit,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 10),
                    CustomButton(
                      text: 'Share Profile',
                      icon: Icons.share,
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Profile Tabs
          const TabBar(
            labelColor: fbPrimary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: fbPrimary,
            tabs: [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),

          // Tab Contents
          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  itemCount: profilePosts.length,
                  itemBuilder: (context, index) {
                    final post = profilePosts[index];

                    return PostCard(
                      name: post['name'],
                      post: post['post'],
                      date: post['date'],
                      likes: post['likes'],
                      comments: post['comments'],
                      imageUrl: post['imageUrl'],
                    );
                  },
                ),
                SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'About Me',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'I am a student who enjoys exploring technology, '
                        'web development, and mobile application development. '
                        'I am passionate about learning new programming skills '
                        'and creating useful and user-friendly applications.',
                        style: TextStyle(fontSize: 15, height: 1.5),
                      ),
                      const Divider(height: 30),
                      const ListTile(
                        leading: Icon(Icons.school),
                        title: Text('Education'),
                        subtitle: Text('College Student'),
                      ),
                      const ListTile(
                        leading: Icon(Icons.code),
                        title: Text('Interests'),
                        subtitle: Text(
                          'Programming, Web Design, and Technology',
                        ),
                      ),
                      const ListTile(
                        leading: Icon(Icons.location_on),
                        title: Text('Profile'),
                        subtitle: Text('Vibely Member'),
                      ),
                    ],
                  ),
                ),
                GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    return Container(
                      color: Colors.grey.shade200,
                      child: Icon(Icons.image, size: 40, color: fbPrimary),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
