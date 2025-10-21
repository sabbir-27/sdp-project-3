import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/complaint_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/products'),
        label: const Text('Add Product'),
        icon: const Icon(Icons.add),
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
          slivers: [
            const SliverAppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Text(
                "Welcome, Sabbir's Electronics",
                style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
              ),
              centerTitle: false,
              expandedHeight: 100,
            ),

            // Analytics Row
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    const StatCard(title: 'Complaints', value: '5', color: AppColors.accentPolice, icon: Icons.report_problem),
                    const SizedBox(width: 16),
                    const StatCard(title: 'Followers', value: '1.2k', color: AppColors.accentShopOwner, icon: Icons.people),
                    const SizedBox(width: 16),
                    StatCard(title: 'Reviews', value: '250', color: Colors.amber.shade700, icon: Icons.star_rate),
                  ],
                ),
              ),
            ),

            // Graph Section Placeholder
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(16),
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Center(child: Text('fl_chart graph will go here')),
              ),
            ),

            // Quick Actions Title
            const SliverToBoxAdapter(
                child: Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text('Recent Complaints', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            )),

            // Recent Complaints List
            SliverList(
              delegate: SliverChildListDelegate([
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: ComplaintTile(title: 'Late Delivery', date: '2024-07-28', status: ComplaintStatus.InReview),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: ComplaintTile(title: 'Incorrect Item Shipped', date: '2024-07-27', status: ComplaintStatus.New),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
