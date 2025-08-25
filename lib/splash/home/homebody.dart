import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  // Sample posts
  final List<Map<String, String>> posts = const [
    {"username": "@alice", "content": "Check out this cool post!"},
    {"username": "@bob", "content": "Flutter is awesome! I'm learning fast."},
    {"username": "@charlie", "content": "UniLink rocks!"},
  ];

  final List<IconData> stories = const [
    Icons.person,
    Icons.person_outline,
    Icons.person,
    Icons.person_outline,
    Icons.person,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final storyRadius = screenWidth * 0.12;
    final iconSize = storyRadius * 0.7;

    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
        vertical: screenHeight * 0.01,
      ),
      children: [
        // Stories
        SizedBox(
          height: storyRadius * 2,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: stories.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withOpacity(0.8),
                        AppColors.primary.withOpacity(0.4),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black45,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: storyRadius,
                    backgroundColor: const Color(0xFF1E1E1E),
                    child: Icon(
                      stories[index],
                      color: Colors.white,
                      size: iconSize,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        SizedBox(height: screenHeight * 0.015), // Gap between stories and posts
        // Posts
        ...posts.map((post) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header: username + button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        post["username"]!,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.045,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                        ),
                        child: const Text(
                          "Link",
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Content
                  Text(
                    post["content"]!,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Footer: like & comment
                  Row(
                    children: [
                      Icon(
                        Icons.favorite_border,
                        color: Colors.white70,
                        size: screenWidth * 0.06,
                      ),
                      SizedBox(width: screenWidth * 0.03),
                      Icon(
                        Icons.comment,
                        color: Colors.white70,
                        size: screenWidth * 0.06,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
