import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Dummy data for posts
  final List<Map<String, String>> posts = const [
    {"username": "@pratyush", "content": "i love anime and you?"},
    {"username": "@bob", "content": "Loving the Flutter dark theme 😎"},
    {"username": "@carla", "content": "What’s your favorite coding snack?"},
    {"username": "@dave", "content": "Working on a new project, stay tuned!"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Icon(Icons.person, color: Colors.white),
                Icon(Icons.search, color: Colors.white),
                Icon(Icons.message, color: Colors.white),
              ],
            ),
            const SizedBox(height: 24),

            // Stories Section
            SizedBox(
              height: 80,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 8,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) => CircleAvatar(
                  radius: 45,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    "S${index + 1}",
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Posts Section
            ...posts.map((post) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row: Avatar, Username, Link Icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.white24,
                                child: Icon(
                                  Icons.person,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                post['username'] ?? '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const Icon(Icons.link, color: AppColors.primary),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Post content
                      Text(
                        post['content'] ?? '',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Like and Comment row
                      Row(
                        children: const [
                          Icon(
                            Icons.favorite_border,
                            color: Colors.white70,
                            size: 20,
                          ),
                          SizedBox(width: 20),
                          Icon(Icons.comment, color: Colors.white70, size: 20),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
