import 'dart:math';
import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';

Map<int, int> selectedPollOptions = {};
Map<int, List<int>> pollResults = {};

List<int> generateRandomPercentages(int count) {
  final rand = Random();
  List<int> values = List.generate(count, (_) => rand.nextInt(100));
  int total = values.reduce((a, b) => a + b);
  return values.map((e) => (e * 100 ~/ total)).toList();
}

Widget postMaker({
  required int index,
  required String username,
  required String userProfile,
  required String content,
  required bool isPoll,
  List<String>? options,
  String? postImage,
}) {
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
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(userProfile),
                    backgroundColor: Colors.white24,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    username,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.link, color: AppColors.primary, size: 20),
                    SizedBox(width: 6),
                    Text(
                      'Link',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Content
          Text(
            content,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),

          if (postImage != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: postImage.startsWith('assets/')
                  ? Image.asset(postImage) // Load from assets
                  : Image.network(postImage), // Load from network
            ),
          ],

          if (isPoll && options != null && options.isNotEmpty)
            Column(
              children: List.generate(options.length, (i) {
                final hasVoted = selectedPollOptions.containsKey(index);
                final resultList = pollResults[index];

                if (hasVoted && resultList != null) {
                  final percent = resultList[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white12,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: percent / 100,
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        Container(
                          height: 40,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                options[i],
                                style: const TextStyle(color: Colors.white),
                              ),
                              Text(
                                "$percent%",
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return RadioListTile<int>(
                    value: i,
                    groupValue: selectedPollOptions[index],
                    onChanged: (val) {
                      selectedPollOptions[index] = val!;
                      pollResults[index] = generateRandomPercentages(
                        options.length,
                      );
                    },
                    activeColor: AppColors.primary,
                    title: Text(
                      options[i],
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                }
              }),
            ),

          const SizedBox(height: 12),

          // Action Row
          Row(
            children: const [
              Icon(Icons.favorite_border, color: Colors.white70, size: 20),
              SizedBox(width: 20),
              Icon(Icons.comment, color: Colors.white70, size: 20),
            ],
          ),
        ],
      ),
    ),
  );
}
