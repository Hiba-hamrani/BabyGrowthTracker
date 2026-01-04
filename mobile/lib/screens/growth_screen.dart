import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:fl_chart/fl_chart.dart';
import '../services/database_helper.dart';
import '../widgets/custom_drawer.dart';
import '../services/l10n.dart';

class GrowthScreen extends ConsumerWidget {
  final int babyId;
  const GrowthScreen({super.key, required this.babyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(databaseProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(L10n.t(context, 'growth_tracking')),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          bottom: TabBar(
            tabs: [
              Tab(icon: const Icon(Icons.list), text: L10n.t(context, 'list')),
              Tab(icon: const Icon(Icons.show_chart), text: L10n.t(context, 'charts')),
            ],
          ),
        ),
        drawer: const CustomDrawer(currentScreen: 'growth'),
        body: StreamBuilder<List<GrowthRecord>>(
          stream: database.watchGrowthRecordsForBaby(babyId),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text('Erreur: ${snapshot.error}'));
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final records = snapshot.data!;

            if (records.isEmpty) {
              return Center(
                child: Text(L10n.t(context, 'no_measure_yet'), textAlign: TextAlign.center),
              );
            }

            return TabBarView(
              children: [
                _buildList(context, records),
                _buildCharts(context, records),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddDialog(context, ref),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, List<GrowthRecord> records) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: records.length,
      itemBuilder: (context, index) {
        final record = records[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${record.dateRecorded.day}/${record.dateRecorded.month}/${record.dateRecorded.year}',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMeasure(context, Icons.monitor_weight, L10n.t(context, 'weight'), record.weightKg != null ? '${record.weightKg} kg' : '-'),
                    _buildMeasure(context, Icons.height, L10n.t(context, 'height'), record.heightCm != null ? '${record.heightCm} cm' : '-'),
                    _buildMeasure(context, Icons.face, L10n.t(context, 'head'), record.headCircumferenceCm != null ? '${record.headCircumferenceCm} cm' : '-'),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCharts(BuildContext context, List<GrowthRecord> records) {
    // Sort records by date for the chart
    final sortedRecords = List<GrowthRecord>.from(records)
      ..sort((a, b) => a.dateRecorded.compareTo(b.dateRecorded));

    if (sortedRecords.isEmpty) return const SizedBox();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildChartCard(context, '${L10n.t(context, 'weight')} (kg)', Colors.blue, sortedRecords, (r) => r.weightKg),
          const SizedBox(height: 24),
          _buildChartCard(context, '${L10n.t(context, 'height')} (cm)', Colors.green, sortedRecords, (r) => r.heightCm),
        ],
      ),
    );
  }

  Widget _buildChartCard(
    BuildContext context, 
    String title, 
    Color color, 
    List<GrowthRecord> records, 
    double? Function(GrowthRecord) valueSelector
  ) {
    final spots = <FlSpot>[];
    for (int i = 0; i < records.length; i++) {
      final value = valueSelector(records[i]);
      if (value != null) {
        // X axis is index for simplicity, ideally it's date
        spots.add(FlSpot(i.toDouble(), value));
      }
    }

    if (spots.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
          Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 16),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: true),
                titlesData: const FlTitlesData(
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey.shade300)),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: color,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: true, color: color.withValues(alpha: 0.1)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeasure(BuildContext context, IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  void _showAddDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AddGrowthRecordDialog(babyId: babyId),
    );
  }
}

class AddGrowthRecordDialog extends ConsumerStatefulWidget {
  final int babyId;
  const AddGrowthRecordDialog({super.key, required this.babyId});

  @override
  ConsumerState<AddGrowthRecordDialog> createState() => _AddGrowthRecordDialogState();
}

class _AddGrowthRecordDialogState extends ConsumerState<AddGrowthRecordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _headController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(L10n.t(context, 'new_measure')),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Text('Date: '),
                  TextButton(
                    onPressed: _pickDate,
                    child: Text("${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}"),
                  ),
                ],
              ),
              TextField(
                controller: _weightController,
                decoration: InputDecoration(labelText: L10n.t(context, 'weight_kg'), hintText: 'ex: 5.2'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              TextField(
                controller: _heightController,
                decoration: InputDecoration(labelText: L10n.t(context, 'height_cm'), hintText: 'ex: 55'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              TextField(
                controller: _headController,
                decoration: InputDecoration(labelText: L10n.t(context, 'head_circ_cm'), hintText: 'ex: 35'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(L10n.t(context, 'cancel'))),
        ElevatedButton(onPressed: _save, child: Text(L10n.t(context, 'save'))),
      ],
    );
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (d != null) setState(() => _selectedDate = d);
  }

  Future<void> _save() async {
    final weight = double.tryParse(_weightController.text);
    final height = double.tryParse(_heightController.text);
    final head = double.tryParse(_headController.text);

    if (weight == null && height == null && head == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(L10n.t(context, 'at_least_one_measure'))),
      );
      return;
    }

    final database = ref.read(databaseProvider);
    await database.addGrowthRecord(GrowthRecordsCompanion(
      babyId: drift.Value(widget.babyId),
      dateRecorded: drift.Value(_selectedDate),
      weightKg: drift.Value(weight),
      heightCm: drift.Value(height),
      headCircumferenceCm: drift.Value(head),
    ));

    if (mounted) Navigator.pop(context);
  }
}
