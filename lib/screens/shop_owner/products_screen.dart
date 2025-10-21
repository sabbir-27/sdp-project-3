import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  // Dummy data for products
  final List<Map<String, dynamic>> productData = const [
    {'name': 'Wireless Mouse', 'price': 25.99, 'imageUrl': 'assets/images/shop_placeholder.png'},
    {'name': 'Bluetooth Keyboard', 'price': 45.50, 'imageUrl': 'assets/images/shop_placeholder.png'},
    {'name': 'USB-C Hub', 'price': 30.00, 'imageUrl': 'assets/images/shop_placeholder.png'},
    {'name': '4K Webcam', 'price': 89.99, 'imageUrl': 'assets/images/shop_placeholder.png'},
    {'name': 'Gaming Headset', 'price': 65.00, 'imageUrl': 'assets/images/shop_placeholder.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Products', style: TextStyle(color: AppColors.textDark)),
        backgroundColor: AppColors.gradientStart.withOpacity(0.8),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // In a real app, this would show a glass popup modal form.
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add Product modal would appear here.')),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(16.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.85,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: productData.length,
          itemBuilder: (context, index) {
            final product = productData[index];
            return Card(
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.grey[200],
                      child: Image.asset(product['imageUrl'], fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => const Icon(Icons.error)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(product['name'], style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text('\$${product['price']}', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.w600)),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(icon: const Icon(Icons.edit, size: 20), onPressed: () {}),
                      IconButton(icon: const Icon(Icons.delete, size: 20, color: AppColors.accentPolice), onPressed: () {}),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
