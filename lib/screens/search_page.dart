import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  
  final List<String> _filters = ['All', 'Images', 'Videos', 'Users', 'Places'];
  
  final List<Map<String, String>> _searchResults = [
    {'username': 'Yang Jungwon', 'avatar': 'assets/images/jungwon_avatar.webp', 'type': 'user'},
    {'username': 'Chiquita', 'avatar': 'assets/images/chiquita.webp', 'type': 'user'},
    {'username': 'Enhypen', 'avatar': 'assets/images/jungwon_avatar.webp', 'type': 'user'},
    {'image': 'assets/images/jungwon.webp', 'type': 'image', 'likes': '12.5K'},
    {'image': 'assets/images/chiquita.webp', 'type': 'image', 'likes': '8.9K'},
    {'image': 'assets/images/jungwon_avatar.webp', 'type': 'image', 'likes': '15.2K'},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF121212) : Colors.white;
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final inputBgColor = isDark ? const Color(0xFF2C2C2C) : Colors.grey[100];
    final textColor = isDark ? Colors.white : Colors.black;
    final subtitleColor = isDark ? Colors.white60 : const Color(0xFF757575);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: inputBgColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: TextField(
            controller: _searchController,
            style: TextStyle(color: textColor),
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(color: subtitleColor),
              border: InputBorder.none,
              icon: Icon(Icons.search, color: subtitleColor),
            ),
            onChanged: (value) {},
          ),
        ),
        actions: [
          IconButton(icon: Icon(Icons.mic, color: subtitleColor), onPressed: () {}),
          IconButton(icon: const Icon(Icons.tune, color: Color(0xFFE60023)), onPressed: () => _showFilterSheet(isDark)),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = filter == _selectedFilter;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (selected) { setState(() => _selectedFilter = filter); },
                    selectedColor: const Color(0xFFE60023).withOpacity(0.2),
                    checkmarkColor: const Color(0xFFE60023),
                    labelStyle: TextStyle(
                      color: isSelected ? const Color(0xFFE60023) : subtitleColor,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final result = _searchResults[index];
                if (result['type'] == 'user') {
                  return _buildUserCard(result, cardColor, textColor, subtitleColor);
                } else {
                  return _buildImageCard(result);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(Map<String, String> user, Color cardColor, Color textColor, Color subtitleColor) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 40, backgroundImage: AssetImage(user['avatar']!)),
            const SizedBox(height: 12),
            Text(user['username']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
            const SizedBox(height: 4),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE60023),
                foregroundColor: Colors.white,
                minimumSize: const Size(100, 32),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('Follow'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(Map<String, String> image) {
    return GestureDetector(
      onTap: () => _showImageLightbox(image['image']!),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(image: AssetImage(image['image']!), fit: BoxFit.cover),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.favorite, color: Colors.white, size: 14),
                const SizedBox(width: 4),
                Text(image['likes']!, style: const TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showFilterSheet(bool isDark) {
    final bgColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    showModalBottomSheet(
      context: context,
      backgroundColor: bgColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Search Filters', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(leading: const Icon(Icons.person, color: Color(0xFFE60023)), title: const Text('Accounts'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
            ListTile(leading: const Icon(Icons.image, color: Color(0xFFE60023)), title: const Text('Images'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
            ListTile(leading: const Icon(Icons.videocam, color: Color(0xFFE60023)), title: const Text('Videos'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
            ListTile(leading: const Icon(Icons.location_on, color: Color(0xFFE60023)), title: const Text('Places'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
          ],
        ),
      ),
    );
  }

  void _showImageLightbox(String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(color: Colors.black87, child: Center(child: InteractiveViewer(child: Image.asset(imageUrl)))),
            ),
            Positioned(top: 50, right: 20, child: IconButton(icon: const Icon(Icons.close, color: Colors.white, size: 30), onPressed: () => Navigator.pop(context))),
          ],
        ),
      ),
    );
  }
}
