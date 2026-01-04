import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/database_helper.dart';
import '../widgets/custom_drawer.dart';
import '../services/l10n.dart';

class MilestonesScreen extends ConsumerWidget {
  final int babyId;
  const MilestonesScreen({super.key, required this.babyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(L10n.t(context, 'milestones')),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: const CustomDrawer(currentScreen: 'milestones'),
      body: StreamBuilder<List<MilestoneWithStatus>>(
        stream: database.watchMilestonesForBaby(babyId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data!;
          if (items.isEmpty) {
            return Center(child: Text(L10n.t(context, 'no_milestones')));
          }

          // Group by month
          final groupedByMonth = <int, List<MilestoneWithStatus>>{};
          for (final item in items) {
            groupedByMonth.putIfAbsent(item.milestone.monthExpected, () => []).add(item);
          }

          final sortedMonths = groupedByMonth.keys.toList()..sort();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sortedMonths.length,
            itemBuilder: (context, index) {
              final month = sortedMonths[index];
              final milestonesForMonth = groupedByMonth[month]!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      '$month ${L10n.t(context, 'month')}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ),
                  ...milestonesForMonth.map((item) => Card(
                        color: item.isAchieved ? Colors.green.shade50 : null,
                        child: CheckboxListTile(
                          title: Text(item.milestone.title),
                          subtitle: item.milestone.category != null
                              ? Text(item.milestone.category!)
                              : null,
                          value: item.isAchieved,
                          onChanged: (bool? value) {
                            database.toggleMilestone(
                              babyId,
                              item.milestone.id,
                              value ?? false,
                            );
                          },
                          secondary: Icon(
                            item.isAchieved
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: item.isAchieved ? Colors.green : Colors.grey,
                          ),
                        ),
                      )),
                  const Divider(),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
