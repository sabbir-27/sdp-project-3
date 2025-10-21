import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class ShopDetailScreen extends StatelessWidget {
  const ShopDetailScreen({super.key});

  // In a real app, you would pass the Shop object here

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/complaint'),
        backgroundColor: AppColors.accentPolice,
        child: const Icon(Icons.report_problem),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
          ),
        ),
        child: CustomScrollView(
          slivers: <Widget>[
            // App Bar with Hero Animation
            SliverAppBar(
              expandedHeight: 250.0,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  "Sabbir's Electronics", // Placeholder
                  style: TextStyle(color: AppColors.textDark),
                ),
                background: Hero(
                  tag: 'shop_image_hero_placeholder', // Use a unique tag
                  child: Image.asset(
                    'assets/images/shop_placeholder.png', // Placeholder
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // Shop Info Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('About the Shop', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('This is a placeholder description for the shop. It provides details about the products and services offered. Find all your electronic needs here!'),
                    const SizedBox(height: 16),
                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton.icon(icon: const Icon(Icons.chat_bubble_outline), label: const Text('Chat'), onPressed: () {}),
                        ElevatedButton.icon(icon: const Icon(Icons.qr_code_scanner), label: const Text('Scan QR'), onPressed: () {}),
                        OutlinedButton.icon(icon: const Icon(Icons.favorite_border), label: const Text('Follow'), onPressed: () {}),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Product Grid Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Products', style: Theme.of(context).textTheme.headlineSmall),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16.0),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    child: Column(
                      children: [
                        Expanded(child: Center(child: Icon(Icons.image, size: 50, color: Colors.grey[400]))),
                        const Text('Product Name'),
                        const Text('\$99.99'),
                        TextButton(child: const Text('Add to Cart'), onPressed: () {}),
                      ],
                    ),
                  );
                },
                itemCount: 6, // Placeholder count
              ),
            )
          ],
        ),
      ),
    );
  }
}
