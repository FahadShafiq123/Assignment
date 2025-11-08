import 'package:flutter/material.dart';
import '../models/post_model.dart';

class PostDetailScreen extends StatelessWidget {
  final PostModel post;

  const PostDetailScreen({Key? key, required this.post}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final comments = [
      {
        'name': 'Sophia Clark',
        'avatar': 'assets/images/girl.jpeg',
        'date': 'Nov 12',
        'comment': 'Sounds amazing! Where exactly did you go?',
        'likes': 25,
        'dislikes': 2,
        'replies': [
          {
            'name': 'Ethan Carter',
            'avatar': 'assets/images/boy.jpg',
            'date': 'Nov 12',
            'comment': "That’s what I was wondering too!",
          },
          {
            'name': 'Lily James',
            'avatar': 'assets/images/girl.jpeg',
            'date': 'Nov 12',
            'comment': "Probably the mountains she mentioned before!",
          },
        ]
      },

    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Post'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    post.body,
                    style: const TextStyle(fontSize: 16, height: 1.4, color: Colors.black87),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _iconWithCount(Icons.favorite_border, '67'),
                      const SizedBox(width: 20),
                      _iconWithCount(Icons.chat_bubble_outline, '32'),
                      const SizedBox(width: 20),
                      _iconWithCount(Icons.share_outlined, '5'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 10),
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      final comment = comments[index];
                      return _commentTile(comment);
                    },
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/images/boy.jpg'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Add comment',
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                      contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconWithCount(IconData icon, String count) {
    return Row(
      children: [
        Icon(icon, size: 22, color: Colors.grey[800]),
        const SizedBox(width: 6),
        Text(count, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _commentTile(Map<String, dynamic> comment) {
    final replies = comment['replies'] as List<dynamic>? ?? [];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(comment['avatar']),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(comment['name'],
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(width: 6),
                        Text(comment['date'],
                            style:
                            const TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(comment['comment'],
                        style:
                        const TextStyle(fontSize: 14, color: Colors.black87)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.thumb_up_alt_outlined,
                            size: 18, color: Colors.grey[700]),
                        const SizedBox(width: 4),
                        Text('${comment['likes']}', style: const TextStyle(fontSize: 13)),
                        const SizedBox(width: 16),
                        Icon(Icons.thumb_down_alt_outlined,
                            size: 18, color: Colors.grey[700]),
                        const SizedBox(width: 4),
                        Text('${comment['dislikes']}',
                            style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (replies.isNotEmpty) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 50),
              child: Column(
                children: replies.map((r) => _replyTile(r)).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _replyTile(Map<String, dynamic> reply) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 16, backgroundImage: AssetImage(reply['avatar'])),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(reply['name'],
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 13)),
                    const SizedBox(width: 6),
                    Text(reply['date'],
                        style:
                        const TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 3),
                Text(reply['comment'],
                    style: const TextStyle(fontSize: 13, color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
