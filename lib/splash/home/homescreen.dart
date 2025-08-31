import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';
import 'package:myapp/splash/home/ui_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> storyImages = [
    'https://stangum.com/assets/img/founder.jpeg',
    'https://randomuser.me/api/portraits/men/2.jpg',
    'https://randomuser.me/api/portraits/women/3.jpg',
    'https://randomuser.me/api/portraits/men/4.jpg',
    'https://randomuser.me/api/portraits/women/5.jpg',
    'https://randomuser.me/api/portraits/men/6.jpg',
    'https://randomuser.me/api/portraits/women/7.jpg',
    'https://randomuser.me/api/portraits/men/8.jpg',
  ];

  final List<Map<String, dynamic>> posts = [
    {
      "username": "@Anirban",
      "userProfile": "https://stangum.com/assets/img/founder.jpeg",
      "content": '''The Language of Talent
Expression club – Department of Languages invites all the undergraduate students to participate in Roots & Rhythms – A Language of Talent. This event is the celebration of India’s rich diversity of Languages, traditions, and art forms. Students are encouraged to showcase the essence of their state, region, tradition or cultural heritage through Dance or Singing performances.
📅   2/9/2025
📍   Seminar Hall
⏰  1:45pm onwards''',
      "isPoll": false,
      "postImage": "assets/pic/post.jpeg",
    },
    {
      "username": "@harsh",
      "userProfile": "https://randomuser.me/api/portraits/men/3.jpg",
      "content": "Where do you all  go for evening meetup?",
      "isPoll": true,
      "options": ["Cafe", "Garden", "Stall", "ice cream"],
    },
    {
      "username": "@pratyush",
      "userProfile": "https://randomuser.me/api/portraits/men/7.jpg",
      "content": "I love You paaro !",
      "isPoll": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              width < 600 ? 16 : 32,
              48,
              width < 600 ? 16 : 32,
              16,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Icons
                  Row(
                    children: [
                      const Text(
                        "UniLink",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.star, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.message, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Stories
                  SizedBox(
                    height: 90,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: storyImages.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) => CircleAvatar(
                        radius: 45,
                        backgroundColor: AppColors.primary,
                        backgroundImage: NetworkImage(storyImages[index]),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Posts
                  ...posts.asMap().entries.map((entry) {
                    final index = entry.key;
                    final post = entry.value;
                    return postMaker(
                      index: index,
                      username: post["username"],
                      userProfile: post["userProfile"],
                      content: post["content"],
                      isPoll: post["isPoll"] ?? false,
                      options: post["options"],
                      postImage: post["postImage"],
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
