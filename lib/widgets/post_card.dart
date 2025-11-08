import 'package:flutter/material.dart';
import '../models/post_model.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  final int index;

  const PostCard({super.key, required this.post, required this.index});

  @override
  Widget build(BuildContext context) {
    // Local asset images (you will add these in assets/images/)
    final List<String> avatars = [
      'assets/images/girl.jpeg',
      'assets/images/boy.jpg',
    ];

    // Alternate between girl and boy images
    final avatarPath = avatars[index % avatars.length];

    // Temporary static post times
    final List<String> times = ['1d', '2d', '3d', '1d', '2d'];
    final timeText = times[index % times.length];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile image (from assets)
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(avatarPath),
          ),
          const SizedBox(width: 12),

          // Post content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name
                Text(
                  post.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),

                // Post text
                Text(
                  post.body,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),

                // Post time
                Text(
                  timeText,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
