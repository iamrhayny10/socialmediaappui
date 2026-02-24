import 'package:flutter/material.dart';

class PinterestGridItem extends StatelessWidget {
  final bool isDark;
  final String imageUrl;
  final String title;
  final String userName;
  final String userAvatar;
  final int likes;
  final int comments;
  final double height;

  const PinterestGridItem({
    super.key,
    required this.isDark,
    required this.imageUrl,
    required this.title,
    required this.userName,
    required this.userAvatar,
    required this.likes,
    required this.comments,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? const Color(0xFF2C2C2C) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subtitleColor = isDark ? Colors.white60 : Colors.grey[600];

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(imageUrl, width: double.infinity, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                return Container(color: Colors.grey[300], child: const Center(child: Icon(Icons.image, size: 40, color: Colors.grey)));
              }),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: textColor), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      CircleAvatar(radius: 12, backgroundImage: AssetImage(userAvatar), backgroundColor: Colors.grey[300]),
                      const SizedBox(width: 8),
                      Expanded(child: Text(userName, style: TextStyle(color: subtitleColor, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis)),
                      Icon(Icons.favorite, size: 14, color: subtitleColor),
                      const SizedBox(width: 2),
                      Text('$likes', style: TextStyle(color: subtitleColor, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PinterestGrid extends StatelessWidget {
  final bool isDark;
  const PinterestGrid({super.key, required this.isDark});

  final List<Map<String, dynamic>> items = const [
    {'imageUrl': 'assets/images/jungwon.webp', 'title': 'Beautiful sunset over the mountains 🌄', 'userName': 'Yang Jungwon', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'likes': 1234, 'comments': 56, 'height': 220.0},
    {'imageUrl': 'assets/images/chiquita.webp', 'title': 'Cute cat looking at camera 🐱', 'userName': 'Chiquita', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'likes': 892, 'comments': 34, 'height': 180.0},
    {'imageUrl': 'assets/images/jungwon_avatar.webp', 'title': 'Minimalist aesthetic vibes ✨', 'userName': 'Design Pro', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'likes': 567, 'comments': 12, 'height': 250.0},
    {'imageUrl': 'assets/images/jungwon.webp', 'title': 'Travel goals for 2024 ✈️', 'userName': 'Traveler', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'likes': 2100, 'comments': 89, 'height': 200.0},
    {'imageUrl': 'assets/images/chiquita.webp', 'title': 'Food coma incoming 🍕', 'userName': 'Foodie', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'likes': 756, 'comments': 23, 'height': 230.0},
    {'imageUrl': 'assets/images/jungwon_avatar.webp', 'title': 'Cozy reading corner 📚', 'userName': 'Bookworm', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'likes': 445, 'comments': 18, 'height': 190.0},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.7,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return PinterestGridItem(
          isDark: isDark,
          imageUrl: item['imageUrl'],
          title: item['title'],
          userName: item['userName'],
          userAvatar: item['userAvatar'],
          likes: item['likes'],
          comments: item['comments'],
          height: item['height'],
        );
      },
    );
  }
}
