import 'package:flutter/material.dart';
import 'theme/app_themes.dart';

// Screen imports
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/customer/home_screen.dart';
import 'screens/customer/shop_detail_screen.dart';
import 'screens/customer/complaint_screen.dart';
import 'screens/shop_owner/dashboard_screen.dart';
import 'screens/shop_owner/products_screen.dart';
import 'screens/shop_owner/chat_screen.dart';
import 'screens/police/dashboard_screen.dart';
import 'screens/police/map_screen.dart';
import 'screens/police/report_screen.dart';

void main() {
  runApp(const SmartShopConnectApp());
}

class SmartShopConnectApp extends StatelessWidget {
  const SmartShopConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartShop Connect',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      
      // Set the initial route back to the login screen
      initialRoute: '/login',
      
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/customer_home': (_) => const HomeScreen(),
        '/shop_detail': (_) => const ShopDetailScreen(),
        '/complaint': (_) => const ComplaintScreen(),
        '/owner_dashboard': (_) => const DashboardScreen(),
        '/products': (_) => const ProductsScreen(),
        '/owner_chat': (_) => const ChatScreen(),
        '/police_dashboard': (_) => const PoliceDashboardScreen(),
        '/police_map': (_) => const PoliceMapScreen(),
        '/police_report': (_) => const ReportScreen(),
      },
    );
  }
}
