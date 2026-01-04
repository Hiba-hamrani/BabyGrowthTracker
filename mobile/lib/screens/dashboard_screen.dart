import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'add_baby_screen.dart';
import 'baby_list_screen.dart';
import 'notifications_screen.dart';
import 'growth_screen.dart';
import '../widgets/custom_drawer.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/database_helper.dart';
import '../services/sync_service.dart';
import '../services/l10n.dart';
import 'daily/daily_tracking_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(databaseProvider);
    
    // Trigger background sync of reference data (once per session ideally, but here on build is okay for now as it's idempotent-ish)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(syncProvider.notifier).fetchMonthlyInfos();
    });

    ref.listen<SyncState>(syncProvider, (previous, next) {
      if (!previous!.syncSuccess && next.syncSuccess) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${L10n.t(context, 'sync')} ${L10n.t(context, 'success')}'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
      if (next.errorMessage != null && next.errorMessage != previous.errorMessage) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.errorMessage!),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(L10n.t(context, 'app_name')),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              );
            },
          ),
        ],
      ),
      drawer: const CustomDrawer(currentScreen: 'dashboard'),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE91E63), Color(0xFFF06292)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFE91E63).withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.child_care, size: 48, color: Colors.white),
                  const SizedBox(height: 16),
                  Text(
                    L10n.t(context, 'welcome'),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    L10n.t(context, 'welcome_sub'),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Advice Card
            StreamBuilder<List<Baby>>(
              stream: database.watchAllBabies(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) return const SizedBox.shrink();
                
                final baby = snapshot.data!.first;
                final age = DateTime.now().difference(baby.birthDate);
                final months = (age.inDays / 30).floor(); // Approximate months
                
                // If months < 1, search for month 1 advice
                final targetMonth = months < 1 ? 1 : months;
                
                return FutureBuilder<MonthlyInfo?>(
                  future: database.getMonthlyInfoForAge(targetMonth),
                  builder: (context, infoSnapshot) {
                    if (!infoSnapshot.hasData || infoSnapshot.data == null) return const SizedBox.shrink();
                    
                    final info = infoSnapshot.data!;
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 24),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        border: Border.all(color: const Color(0xFFE91E63).withValues(alpha: 0.1)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF3E0),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.lightbulb_outline, color: Color(0xFFFF9800)),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '${L10n.t(context, 'advice')}: ${info.monthAge} ${L10n.t(context, 'month')}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFE65100),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            info.description,
                            style: const TextStyle(fontSize: 14, color: Color(0xFF424242)),
                          ),
                          if (info.foodAdvice != null) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE1F5FE),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.restaurant, size: 16, color: Color(0xFF0288D1)),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      info.foodAdvice!,
                                      style: const TextStyle(fontSize: 13, color: Color(0xFF01579B)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                );
              },
            ),
            
            // Growth Overview Card
            StreamBuilder<List<Baby>>(
              stream: database.watchAllBabies(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) return const SizedBox.shrink();
                final baby = snapshot.data!.first;
                
                return StreamBuilder<List<GrowthRecord>>(
                  stream: database.watchGrowthRecordsForBaby(baby.id),
                  builder: (context, growthSnapshot) {
                    if (!growthSnapshot.hasData || growthSnapshot.data!.isEmpty) return const SizedBox.shrink();
                    final records = growthSnapshot.data!.take(5).toList().reversed.toList();
                    
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 24),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  L10n.t(context, 'growth_overview'),
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              TextButton(
                                onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => GrowthScreen(babyId: baby.id)),
                                ),
                                child: Text(L10n.t(context, 'see_all')),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 100,
                            child: LineChart(
                              LineChartData(
                                gridData: const FlGridData(show: false),
                                titlesData: const FlTitlesData(show: false),
                                borderData: FlBorderData(show: false),
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: records.asMap().entries.map((e) {
                                      return FlSpot(e.key.toDouble(), e.value.weightKg ?? 0);
                                    }).toList(),
                                    isCurved: true,
                                    color: const Color(0xFFE91E63),
                                    barWidth: 3,
                                    isStrokeCapRound: true,
                                    dotData: const FlDotData(show: true),
                                    belowBarData: BarAreaData(
                                      show: true,
                                      color: const Color(0xFFE91E63).withValues(alpha: 0.1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: Text(
                              L10n.t(context, 'weight_evolution'),
                              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
            
            // Daily Tracking Card
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 24),
              child: ElevatedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DailyTrackingScreen()),
                ),
                icon: const Icon(Icons.edit_calendar, size: 28),
                label: const Text('Suivi Quotidien (Repas/Dodo/Couches)', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD54F), // Gold-ish
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                ),
              ),
            ),

            // Quick Actions
            Text(
              L10n.t(context, 'quick_actions'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _buildQuickAction(
                    context,
                    icon: Icons.child_care,
                    label: L10n.t(context, 'my_babies'),
                    color: const Color(0xFF00BCD4),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BabyListScreen()),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildQuickAction(
                    context,
                    icon: Icons.add_circle_outline,
                    label: L10n.t(context, 'add_baby'),
                    color: const Color(0xFFFF9800),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddBabyScreen()),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Baby List Preview
            Text(
              L10n.t(context, 'your_babies'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            
            StreamBuilder<List<Baby>>(
              stream: database.watchAllBabies(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.baby_changing_station,
                            size: 64,
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            L10n.t(context, 'no_babies_recorded'),
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const AddBabyScreen()),
                            ),
                            icon: const Icon(Icons.add),
                            label: Text(L10n.t(context, 'add_baby')),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                
                final babies = snapshot.data!;
                return Column(
                  children: babies.take(3).map((baby) => _buildBabyCard(context, baby)).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(height: 12),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBabyCard(BuildContext context, Baby baby) {
    final age = DateTime.now().difference(baby.birthDate);
    final months = (age.inDays / 30).floor();
    final ageText = months < 12 
        ? '$months ${L10n.t(context, 'month')}' 
        : '${(months / 12).floor()} ${L10n.t(context, 'year')}';
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: baby.gender == 'M' 
              ? const Color(0xFF42A5F5) 
              : const Color(0xFFF48FB1),
          child: Text(
            baby.name[0].toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          baby.name,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        subtitle: Text(ageText),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BabyListScreen()),
        ),
      ),
    );
  }
}
