import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Picture
              CircleAvatar(
                radius: 70,
                backgroundImage: NetworkImage(
                  'https://stangum.com/assets/img/founder.jpeg',
                ),
                backgroundColor: Colors.white24,
              ),

              const SizedBox(height: 16),

              // Name & Username
              const Text(
                "Anirban",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "@anni",
                style: TextStyle(color: Colors.grey[400], fontSize: 14),
              ),
              const SizedBox(height: 16),

              // Link & Message Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _RoundedActionButton(
                    icon: Icons.link,
                    label: "Link",
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _RoundedActionButton(
                    icon: Icons.message,
                    label: "Message",
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Followed by text
              Text(
                "Followed by Paaro, Pratyush...",
                style: TextStyle(color: Colors.grey[400], fontSize: 13),
              ),
              const SizedBox(height: 24),

              // About Section
              _SectionCard(
                title: "About",
                content:
                    "CS student passionate about building for the web and solving real-world problems.",
              ),

              const SizedBox(height: 16),

              // Hobbies Section
              _SectionCard(
                title: "Hobbies",
                content: "Coding, Music, Football, Reading",
              ),

              const SizedBox(height: 24),

              // Tabs for Post, Article, Media
              Container(
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _TabButton(label: "Posts", selected: true),
                    _TabButton(label: "Articles"),
                    _TabButton(label: "Media"),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Dummy content for selected tab
              _PostPreview(
                title: "Hiring Digital Marketers for UniLink",
                date: "2 days ago",
              ),
              _PostPreview(
                title: "Spotted Abel in Auditorium",
                date: "1 week ago",
              ),
              _PostPreview(
                title: "Today the Wifi signal was great",
                date: "2 weeks ago",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Button
class _RoundedActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _RoundedActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Simple Card Section (About, Hobbies)
class _SectionCard extends StatelessWidget {
  final String title;
  final String content;

  const _SectionCard({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}

// Tab Button Widget (Post, Article, Media)
class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;

  const _TabButton({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: selected ? AppColors.primary : Colors.white70,
        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        fontSize: 14,
      ),
    );
  }
}

// Dummy Post Preview
class _PostPreview extends StatelessWidget {
  final String title;
  final String date;

  const _PostPreview({required this.title, required this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.post_add, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
