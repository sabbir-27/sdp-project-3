import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports & Analytics', style: TextStyle(color: AppColors.textDark)),
        backgroundColor: AppColors.gradientStart.withOpacity(0.8),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Pie Chart Placeholder
            Text('Fine Distribution', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(child: Text('Pie Chart (fl_chart) will go here')),
            ),
            const SizedBox(height: 24),

            // Line Chart Placeholder
            Text('Complaint Trends', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(child: Text('Line Chart (fl_chart) will go here')),
            ),
            const SizedBox(height: 24),

            // Weekly Stats
            Text('Weekly Stats', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            const Card(
              elevation: 2,
              child: ListTile(
                leading: Icon(Icons.arrow_upward, color: Colors.green),
                title: Text('New Complaints'),
                trailing: Text('+15%', style: TextStyle(color: Colors.green, fontSize: 16)),
              ),
            ),
            const Card(
              elevation: 2,
              child: ListTile(
                leading: Icon(Icons.arrow_downward, color: Colors.red),
                title: Text('Resolved Cases'),
                trailing: Text('-5%', style: TextStyle(color: Colors.red, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
