import 'package:flutter/material.dart';

class StoriesSection extends StatelessWidget {
  final bool isDark;
  const StoriesSection({super.key, required this.isDark});

  final List<Map<String, String>> stories = const [
    {'userName': 'Your Story', 'imageUrl': '', 'avatar': 'assets/images/jungwon_avatar.webp', 'isMe': 'true'},
    {'userName': 'Yang Jungwon', 'imageUrl': 'assets/images/jungwon.webp', 'avatar': 'assets/images/jungwon_avatar.webp'},
    {'userName': 'Chiquita', 'imageUrl': 'assets/images/chiquita.webp', 'avatar': 'assets/images/jungwon_avatar.webp'},
    {'userName': 'Heeseung', 'imageUrl': 'assets/images/jungwon_avatar.webp', 'avatar': 'assets/images/jungwon_avatar.webp'},
    {'userName': 'Jay', 'imageUrl': 'assets/images/jungwon.webp', 'avatar': 'assets/images/jungwon_avatar.webp'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.symmetric(vertical: 10),
      color: isDark ? const Color(0xFF121212) : Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          final hasImage = story['imageUrl'] != null && story['imageUrl']!.isNotEmpty;
          final isMyStory = story['isMe'] == 'true';

          return Container(
            width: 110,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: isMyStory ? const Color(0xFFE60023) : (isDark ? const Color(0xFF2C2C2C) : Colors.grey[300]),
              image: hasImage ? DecorationImage(image: AssetImage(story['imageUrl']!), fit: BoxFit.cover) : null,
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 8,
                  left: 8,
                  child: isMyStory
                      ? Container(decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.add_circle, color: Color(0xFFE60023), size: 35))
                      : Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFE60023), width: 3)),
                          child: CircleAvatar(radius: 15, backgroundColor: Colors.grey, backgroundImage: story['avatar'] != null ? AssetImage(story['avatar']!) : null),
                        ),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  right: 8,
                  child: Text(story['userName']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12, shadows: [Shadow(blurRadius: 4, color: Colors.black)]), maxLines: 2, overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
