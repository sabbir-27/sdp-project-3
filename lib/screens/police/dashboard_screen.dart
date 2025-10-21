import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/complaint_tile.dart';

class PoliceDashboardScreen extends StatelessWidget {
  const PoliceDashboardScreen({super.key});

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
            const SliverAppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Text(
                'Police Dashboard',
                style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
              ),
              centerTitle: false,
              expandedHeight: 100,
            ),
            // Top Stats Cards
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    const StatCard(title: 'Total Complaints', value: '32', color: AppColors.accentPolice, icon: Icons.warning),
                    const SizedBox(width: 16),
                    StatCard(title: 'Warnings', value: '15', color: Colors.orange.shade700, icon: Icons.info_outline),
                    const SizedBox(width: 16),
                    StatCard(title: 'Fines Issued', value: '5', color: Colors.red.shade700, icon: Icons.gavel),
                  ],
                ),
              ),
            ),
            // Map View Placeholder
            SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/police_map'),
                child: Container(
                  margin: const EdgeInsets.all(16),
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.primary)
                  ),
                  child: const Center(child: Text('Map View with Shop Markers\n(Tap to open)', textAlign: TextAlign.center)),
                ),
              ),
            ),
            // Complaint List Title
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: Text('High-Priority Complaints', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
            // Complaint List
            SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ComplaintTile(
                    title: 'Illegal Parking Violation',
                    date: '2024-07-28',
                    status: ComplaintStatus.New, // Uses the enum from the widget
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ComplaintTile(
                    title: 'After-hours Noise Complaint',
                    date: '2024-07-27',
                    status: ComplaintStatus.InReview,
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
