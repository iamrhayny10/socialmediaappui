import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FeedPost extends StatefulWidget {
  final bool isDark;
  final String username;
  final String userAvatar;
  final String imageUrl;
  final String caption;
  final int likes;
  final int comments;
  final String timeAgo;

  const FeedPost({
    super.key,
    required this.isDark,
    required this.username,
    required this.userAvatar,
    required this.imageUrl,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.timeAgo,
  });

  @override
  State<FeedPost> createState() => _FeedPostState();
}

class _FeedPostState extends State<FeedPost> {
  bool _isLiked = false;
  bool _isSaved = false;
  int _likeCount = 0;
  bool _showComments = false;
  final TextEditingController _commentController = TextEditingController();
  final List<Map<String, String>> _comments = [
    {'user': 'fan_account', 'text': 'So cool! 🔥', 'time': '1h'},
    {'user': 'kpop_lover', 'text': 'Love this! 💕', 'time': '2h'},
  ];

  @override
  void initState() {
    super.initState();
    _likeCount = widget.likes;
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = widget.isDark ? Colors.white : Colors.black87;
    final subtitleColor = widget.isDark ? Colors.white60 : const Color(0xFF757575);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      elevation: 2,
      color: bgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(radius: 18, backgroundImage: AssetImage(widget.userAvatar)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.username, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: textColor)),
                      Text(widget.timeAgo, style: TextStyle(color: subtitleColor, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(icon: Icon(Icons.more_horiz, color: textColor), onPressed: () => _showPostOptions()),
              ],
            ),
          ),
          GestureDetector(
            onDoubleTap: _toggleLike,
            onTap: () => _showImageLightbox(),
            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(widget.imageUrl, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                    return Container(color: Colors.grey[300], child: const Center(child: Icon(Icons.image, size: 50, color: Colors.grey)));
                  }),
                ),
                if (_isLiked) Center(child: const Icon(Icons.favorite, color: Colors.white, size: 100).animate().scale(begin: const Offset(0, 0), end: const Offset(1, 1), duration: 300.ms).then().fadeOut(duration: 300.ms)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                GestureDetector(onTap: _toggleLike, child: Icon(_isLiked ? Icons.favorite : Icons.favorite_border, size: 28, color: _isLiked ? const Color(0xFFE60023) : textColor)),
                IconButton(icon: Icon(Icons.chat_bubble_outline, size: 26, color: textColor), onPressed: () => _toggleComments()),
                IconButton(icon: Icon(Icons.send_outlined, size: 26, color: textColor), onPressed: () => _showShareSheet()),
                const Spacer(),
                GestureDetector(onTap: () => setState(() => _isSaved = !_isSaved), child: Icon(_isSaved ? Icons.bookmark : Icons.bookmark_border, size: 26, color: _isSaved ? const Color(0xFFE60023) : textColor)),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text('$_likeCount likes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: textColor))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: RichText(
              maxLines: _showComments ? null : 3,
              overflow: _showComments ? TextOverflow.visible : TextOverflow.ellipsis,
              text: TextSpan(style: TextStyle(color: textColor, fontSize: 13), children: [
                TextSpan(text: '${widget.username} ', style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
                TextSpan(text: widget.caption, style: TextStyle(color: textColor)),
              ]),
            ),
          ),
          if (_showComments) _buildCommentsSection(textColor, subtitleColor),
          if (widget.comments > 0 && !_showComments) Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: GestureDetector(onTap: () => _toggleComments(), child: Text('View all ${widget.comments} comments', style: TextStyle(color: subtitleColor, fontSize: 13)))),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildCommentsSection(Color textColor, Color subtitleColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          ..._comments.map((comment) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(radius: 14, backgroundColor: Colors.grey[300], child: Text(comment['user']![0].toUpperCase(), style: const TextStyle(fontSize: 10))),
            const SizedBox(width: 8),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              RichText(text: TextSpan(style: TextStyle(color: textColor, fontSize: 13), children: [TextSpan(text: '${comment['user']} ', style: TextStyle(fontWeight: FontWeight.bold, color: textColor)), TextSpan(text: comment['text'], style: TextStyle(color: textColor))])),
              Text(comment['time']!, style: TextStyle(color: subtitleColor, fontSize: 11)),
            ])),
          ]))),
          Row(children: [
            const CircleAvatar(radius: 14, backgroundColor: Color(0xFFE60023), child: Icon(Icons.person, size: 14, color: Colors.white)),
            const SizedBox(width: 8),
            Expanded(child: TextField(controller: _commentController, decoration: InputDecoration(hintText: 'Add a comment...', border: InputBorder.none, hintStyle: TextStyle(color: subtitleColor), isDense: true, contentPadding: const EdgeInsets.symmetric(vertical: 8)), onSubmitted: (value) => _addComment())),
            IconButton(icon: const Icon(Icons.send, size: 20, color: Color(0xFFE60023)), onPressed: _addComment),
          ]),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  void _toggleLike() { setState(() { _isLiked = !_isLiked; _likeCount += _isLiked ? 1 : -1; }); }
  void _toggleComments() { setState(() => _showComments = !_showComments); }
  void _addComment() { if (_commentController.text.trim().isNotEmpty) { setState(() { _comments.add({'user': 'you', 'text': _commentController.text, 'time': 'now'}); _commentController.clear(); }); } }
  
  void _showPostOptions() {
    showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Options', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ListTile(leading: const Icon(Icons.link, color: Color(0xFFE60023)), title: const Text('Copy link'), onTap: () {}),
        ListTile(leading: const Icon(Icons.share, color: Color(0xFFE60023)), title: const Text('Share to'), onTap: () {}),
        ListTile(leading: const Icon(Icons.report, color: Colors.orange), title: const Text('Report'), onTap: () {}),
      ])));
  }

  void _showShareSheet() {
    showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Share', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ListTile(leading: const Icon(Icons.message, color: Color(0xFFE60023)), title: const Text('Message'), onTap: () {}),
        ListTile(leading: const Icon(Icons.email, color: Color(0xFFE60023)), title: const Text('Email'), onTap: () {}),
        ListTile(leading: const Icon(Icons.copy, color: Color(0xFFE60023)), title: const Text('Copy link'), onTap: () {}),
      ])));
  }

  void _showImageLightbox() {
    showDialog(context: context, builder: (context) => Dialog(backgroundColor: Colors.transparent, insetPadding: EdgeInsets.zero,
      child: Stack(children: [
        GestureDetector(onTap: () => Navigator.pop(context), child: Container(color: Colors.black87, child: Center(child: InteractiveViewer(child: Image.asset(widget.imageUrl))))),
        Positioned(top: 50, right: 20, child: IconButton(icon: const Icon(Icons.close, color: Colors.white, size: 30), onPressed: () => Navigator.pop(context))),
      ])));
  }
}
