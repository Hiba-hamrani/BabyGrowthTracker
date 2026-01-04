import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../services/database_helper.dart';
import '../../utils/theme.dart';

class SummaryScreen extends ConsumerStatefulWidget {
  const SummaryScreen({super.key});

  @override
  ConsumerState<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends ConsumerState<SummaryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Alimentation', icon: Icon(FontAwesomeIcons.bottleWater)),
            Tab(text: 'Sommeil', icon: Icon(FontAwesomeIcons.bed)),
            Tab(text: 'Couches', icon: Icon(FontAwesomeIcons.poo)),
          ],
        ),
      ),
      body: FutureBuilder<List<Baby>>(
        future: ref.read(databaseProvider).getAllBabies(),
        builder: (context, snapshot) {
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun bébé sélectionné'));
          }
          final babyId = snapshot.data!.first.id;

          return TabBarView(
            controller: _tabController,
            children: [
              _FeedingList(babyId: babyId),
              _SleepList(babyId: babyId),
              _DiaperList(babyId: babyId),
            ],
          );
        },
      ),
    );
  }
}

class _FeedingList extends ConsumerWidget {
  final int babyId;
  const _FeedingList({required this.babyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    return StreamBuilder<List<Feeding>>(
      stream: db.watchFeedingsForBaby(babyId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Aucun repas enregistré'));
        }
        final feedings = snapshot.data!;
        return ListView.builder(
          itemCount: feedings.length,
          itemBuilder: (context, index) {
            final item = feedings[index];
            return Dismissible(
              key: Key('feeding_${item.id}'),
              background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
              direction: DismissDirection.endToStart,
              onDismissed: (_) {
                db.deleteFeeding(item.id);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Supprimé')));
              },
              child: ListTile(
                leading: Icon(_getIconForType(item.type), color: Colors.orange),
                title: Text('${_getTypeLabel(item.type)} ${item.quantity != null ? "(${item.quantity} ml)" : ""}'),
                subtitle: Text(DateFormat('dd/MM HH:mm').format(item.startTime)),
                trailing: item.side != null ? Text(item.side!) : null,
              ),
            );
          },
        );
      },
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'breast': return FontAwesomeIcons.personBreastfeeding;
      case 'bottle': return FontAwesomeIcons.bottleWater;
      case 'solid': return FontAwesomeIcons.bowlFood;
      default: return FontAwesomeIcons.utensils;
    }
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'breast': return 'Allaitement';
      case 'bottle': return 'Biberon';
      case 'solid': return 'Solide';
      default: return type;
    }
  }
}

class _SleepList extends ConsumerWidget {
  final int babyId;
  const _SleepList({required this.babyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    return StreamBuilder<List<SleepRecord>>(
      stream: db.watchSleepRecordsForBaby(babyId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Aucun dodo enregistré'));
        }
        final sleeps = snapshot.data!;
        return ListView.builder(
          itemCount: sleeps.length,
          itemBuilder: (context, index) {
            final item = sleeps[index];
            final duration = item.endTime != null ? item.endTime!.difference(item.startTime) : null;
            
            return Dismissible(
              key: Key('sleep_${item.id}'),
              background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
              direction: DismissDirection.endToStart,
              onDismissed: (_) {
                db.deleteSleepRecord(item.id);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Supprimé')));
              },
              child: ListTile(
                leading: const Icon(FontAwesomeIcons.bed, color: Colors.indigo),
                title: Text(DateFormat('dd/MM HH:mm').format(item.startTime)),
                subtitle: Text(item.endTime != null ? 'Fin: ${DateFormat('HH:mm').format(item.endTime!)}' : 'En cours...'),
                trailing: duration != null ? Text('${duration.inHours}h ${duration.inMinutes % 60}m') : null,
              ),
            );
          },
        );
      },
    );
  }
}

class _DiaperList extends ConsumerWidget {
  final int babyId;
  const _DiaperList({required this.babyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    return StreamBuilder<List<DiaperChange>>(
      stream: db.watchDiaperChangesForBaby(babyId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Aucune couche enregistrée'));
        }
        final diapers = snapshot.data!;
        return ListView.builder(
          itemCount: diapers.length,
          itemBuilder: (context, index) {
            final item = diapers[index];
            return Dismissible(
              key: Key('diaper_${item.id}'),
              background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
              direction: DismissDirection.endToStart,
              onDismissed: (_) {
                db.deleteDiaperChange(item.id);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Supprimé')));
              },
              child: ListTile(
                leading: Icon(FontAwesomeIcons.poo, color: _getColorForType(item.type)),
                title: Text(_getTypeLabel(item.type)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(DateFormat('dd/MM HH:mm').format(item.time)),
                    if (item.notes != null && item.notes!.isNotEmpty)
                      Text(item.notes!, style: const TextStyle(color: Colors.black87, fontStyle: FontStyle.italic)),
                  ],
                ),
                trailing: null,
              ),
            );
          },
        );
      },
    );
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'urine': return 'Pipi';
      case 'stool': return 'Caca';
      case 'mixed': return 'Mixte';
      default: return type;
    }
  }

  Color _getColorForType(String type) {
    switch (type) {
      case 'urine': return Colors.yellow[700]!;
      case 'stool': return Colors.brown;
      case 'mixed': return Colors.orange;
      default: return Colors.grey;
    }
  }
}
