import 'package:flutter/material.dart';
import '../screens/home_screen.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>(); // Key to control drawer

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          // Replaced leading to show profile/menu to open the Side Bar
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => _scaffoldKey.currentState?.openDrawer(),
          ),
          title: const Text(
            'facebook',
            style: TextStyle(
              color: Colors.blueAccent,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: -1.2,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.message, color: Colors.black),
              onPressed: () {},
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: Colors.blueAccent,
            indicatorWeight: 3,
            labelColor: Colors.blueAccent,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(icon: Icon(Icons.home_filled, size: 28)),
              Tab(icon: Icon(Icons.ondemand_video_sharp, size: 28)),
              Tab(icon: Icon(Icons.storefront_sharp, size: 28)),
              Tab(icon: Icon(Icons.notifications, size: 28)),
              Tab(icon: Icon(Icons.person_outline_sharp, size: 28)),
            ],
          ),
        ),
        // Added the Side Navigation Bar (Drawer)
        drawer: Drawer(
          child: Column(
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: Colors.white),
                accountName: const Text("User Name", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                accountEmail: const Text("See your profile", style: TextStyle(color: Colors.grey)),
                currentAccountPicture: const CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Icon(Icons.person, color: Colors.white, size: 40),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.group, color: Colors.blue),
                title: const Text("Groups"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.history, color: Colors.blue),
                title: const Text("Memories"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.bookmark, color: Colors.purple),
                title: const Text("Saved"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.flag, color: Colors.orange),
                title: const Text("Pages"),
                onTap: () {},
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.grey),
                title: const Text("Settings & Privacy"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.help, color: Colors.grey),
                title: const Text("Help & Support"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.grey),
                title: const Text("Logout"),
                onTap: () {},
              ),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            HomeScreen(), // Using your Chat/Home screen here
            Center(child: Text("Reels")),
            Center(child: Text("Marketplace")),
            Center(child: Text("Notifications")),
            Center(child: Text("Profile")),
          ],
        ),
      ),
    );
  }
}