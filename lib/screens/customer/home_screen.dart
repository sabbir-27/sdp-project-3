import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import '../../theme/app_colors.dart';
import '../../widgets/shop_card.dart'; // Import the new widget

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Dummy data for shop cards
  final List<Map<String, dynamic>> shopData = [
    {
      'name': 'Sabbir\'s Electronics',
      'description': 'Latest gadgets and electronics.',
      'rating': 4.5,
      'distance': '1.2 km',
      'imageUrl': 'assets/images/shop_placeholder.png'
    },
    {
      'name': 'Green Grocers',
      'description': 'Fresh and organic vegetables.',
      'rating': 4.8,
      'distance': '800 m',
      'imageUrl': 'assets/images/shop_placeholder.png'
    },
    {
      'name': 'Bookworm Corner',
      'description': 'A cozy place for book lovers.',
      'rating': 4.7,
      'distance': '2.5 km',
      'imageUrl': 'assets/images/shop_placeholder.png'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              pinned: true,
              snap: false,
              backgroundColor: AppColors.gradientStart.withOpacity(0.8),
              title: const Text('Find Nearby Shops', style: TextStyle(color: AppColors.textDark)),
              actions: [
                IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
              ],
            ),
            // Search Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: GlassmorphicContainer(
                    width: double.infinity,
                    height: 50,
                    borderRadius: 16,
                    blur: 15,
                    alignment: Alignment.center,
                    border: 1,
                    linearGradient: LinearGradient(colors: [Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.3)]),
                    borderGradient: LinearGradient(colors: [AppColors.primary.withOpacity(0.4), Colors.white.withOpacity(0.4)]),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search for shops...',
                          border: InputBorder.none,
                          icon: Icon(Icons.search, color: AppColors.textDark),
                        ),
                      ),
                    )
                ),
              ),
            ),
            // Shop Card List
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final shop = shopData[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: ShopCard(
                      name: shop['name'],
                      description: shop['description'],
                      rating: shop['rating'],
                      distance: shop['distance'],
                      imageUrl: shop['imageUrl'],
                    ),
                  );
                },
                childCount: shopData.length,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.report_problem), label: 'Complaints'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
