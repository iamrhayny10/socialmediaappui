import 'package:flutter/material.dart';
import 'stories.dart';
import 'pinterest_grid.dart';
import 'feed_post.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showGrid = false;
  final GlobalKey<RefreshIndicatorState> _refreshKey = GlobalKey<RefreshIndicatorState>();

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 2));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          "K-Files",
          style: TextStyle(
            color: Color(0xFFE60023),
            fontWeight: FontWeight.bold,
            fontSize: 26,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: isDark ? Colors.white : Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.chat_bubble_outline, color: isDark ? Colors.white : Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          StoriesSection(isDark: isDark),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _buildToggleButton(!_showGrid, Icons.view_agenda, 'Feed', isDark),
                const SizedBox(width: 12),
                _buildToggleButton(_showGrid, Icons.grid_view, 'Grid', isDark),
              ],
            ),
          ),
          Expanded(
            child: _showGrid 
              ? PinterestGrid(isDark: isDark) 
              : RefreshIndicator(
                  key: _refreshKey,
                  onRefresh: _onRefresh,
                  color: const Color(0xFFE60023),
                  child: _buildFeedList(isDark),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton(bool isSelected, IconData icon, String label, bool isDark) {
    return GestureDetector(
      onTap: () => setState(() => _showGrid = !_showGrid),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE60023) : (isDark ? const Color(0xFF2C2C2C) : Colors.grey[100]),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.grey[600])),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.grey[600]),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedList(bool isDark) {
    final posts = [
      {'username': 'Yang Jungwon', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'imageUrl': 'assets/images/jungwon.webp', 'caption': 'Beautiful moment captured ✨ #kpop #enhypen', 'likes': 12453, 'comments': 234, 'timeAgo': '2h'},
      {'username': 'Chiquita', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'imageUrl': 'assets/images/chiquita.webp', 'caption': 'Cutie pie 🐱💕', 'likes': 8923, 'comments': 156, 'timeAgo': '4h'},
      {'username': 'Heeseung', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'imageUrl': 'assets/images/jungwon_avatar.webp', 'caption': 'New look for the comeback! 🔥', 'likes': 15678, 'comments': 412, 'timeAgo': '6h'},
      {'username': 'Lisa', 'userAvatar': 'assets/images/jungwon_avatar.webp', 'imageUrl': 'assets/images/lisa.webp', 'caption': 'New look for the comeback! 🔥', 'likes': 15678, 'comments': 412, 'timeAgo': '6h'},
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return FeedPost(
          isDark: isDark,
          username: post['username'] as String,
          userAvatar: post['userAvatar'] as String,
          imageUrl: post['imageUrl'] as String,
          caption: post['caption'] as String,
          likes: post['likes'] as int,
          comments: post['comments'] as int,
          timeAgo: post['timeAgo'] as String,
        );
      },
    );
  }
}
