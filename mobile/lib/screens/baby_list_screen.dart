import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/database_helper.dart';
import 'health_screen.dart';
import 'milestones_screen.dart';
import 'growth_screen.dart';
import '../services/pdf_service.dart';
import '../widgets/custom_drawer.dart';
import '../services/l10n.dart';

class BabyListScreen extends ConsumerWidget {
  const BabyListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(title: Text(L10n.t(context, 'my_babies'))),
      drawer: const CustomDrawer(currentScreen: 'babies'),
      body: StreamBuilder<List<Baby>>(
        stream: database.select(database.babies).watch(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final babies = snapshot.data!;

          if (babies.isEmpty) {
            return Center(child: Text(L10n.t(context, 'no_babies')));
          }

          return ListView.builder(
            itemCount: babies.length,
            itemBuilder: (context, index) {
              final baby = babies[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: baby.gender == 'F' ? Colors.pinkAccent.shade100 : Colors.blueAccent.shade100,
                    child: Text(baby.name[0].toUpperCase()),
                  ),
                  title: Text(baby.name),
                  subtitle: Text('${L10n.t(context, 'born_on')} ${baby.birthDate.day}/${baby.birthDate.month}/${baby.birthDate.year}'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showBabyOptions(context, ref, baby),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showBabyOptions(BuildContext context, WidgetRef ref, Baby baby) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.medical_services, color: Colors.blue),
                title: Text(L10n.t(context, 'health_vaccines')),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => HealthScreen(babyId: baby.id),
                  ));
                },
              ),
              ListTile(
                leading: const Icon(Icons.star, color: Colors.orange),
                title: Text(L10n.t(context, 'milestones')),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => MilestonesScreen(babyId: baby.id),
                  ));
                },
              ),
              ListTile(
                leading: const Icon(Icons.show_chart, color: Colors.green),
                title: Text(L10n.t(context, 'growth')),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => GrowthScreen(babyId: baby.id),
                  ));
                },
              ),
              ListTile(
                leading: const Icon(Icons.picture_as_pdf, color: Colors.redAccent),
                title: Text(L10n.t(context, 'health_record_pdf')),
                onTap: () async {
                  Navigator.pop(context);
                  
                  // Show loading
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(L10n.t(context, 'generating_pdf'))),
                  );

                  try {
                    // Fetch data
                    final db = ref.read(databaseProvider);
                    // Fetch all data in parallel
                    final results = await Future.wait([
                      db.watchGrowthRecordsForBaby(baby.id).first,
                      (db.select(db.vaccinations)..where((t) => t.babyId.equals(baby.id))).get(),
                      db.getFeedingsForBaby(baby.id),
                      db.getSleepRecordsForBaby(baby.id),
                      db.getDiaperChangesForBaby(baby.id),
                    ]);

                    final growthRecords = results[0] as List<GrowthRecord>;
                    final vaccines = results[1] as List<Vaccination>;
                    final feedings = results[2] as List<Feeding>;
                    final sleepRecords = results[3] as List<SleepRecord>;
                    final diaperChanges = results[4] as List<DiaperChange>;

                    // Generate PDF
                    if (context.mounted) {
                      await PdfService().generateAndPreviewHealthRecord(
                        context: context,
                        baby: baby,
                        growthRecords: growthRecords,
                        vaccinations: vaccines,
                        feedings: feedings,
                        sleepRecords: sleepRecords,
                        diaperChanges: diaperChanges,
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Erreur PDF: $e')),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
