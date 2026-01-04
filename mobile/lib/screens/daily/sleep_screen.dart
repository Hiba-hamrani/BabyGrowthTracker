import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' as drift;
import '../../services/database_helper.dart';
import '../../utils/theme.dart';

class SleepScreen extends ConsumerStatefulWidget {
  const SleepScreen({super.key});

  @override
  ConsumerState<SleepScreen> createState() => _SleepScreenState();
}

class _SleepScreenState extends ConsumerState<SleepScreen> {
  DateTime _startTime = DateTime.now();
  DateTime? _endTime;
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectTime(bool isStart) async {
    final initialDate = isStart ? _startTime : (_endTime ?? DateTime.now());
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      if (!mounted) return;
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(initialDate),
      );
      if (pickedTime != null) {
        setState(() {
          final dt = DateTime(pickedDate.year, pickedDate.month, pickedDate.day, pickedTime.hour, pickedTime.minute);
          if (isStart) {
            _startTime = dt;
          } else {
            _endTime = dt;
          }
        });
      }
    }
  }

  Future<void> _saveSleep() async {
    final db = ref.read(databaseProvider);
    final babies = await db.getAllBabies();
    if (!mounted) return;
    if (babies.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Aucun bébé sélectionné')));
      return;
    }
    final babyId = babies.first.id;

    if (_endTime != null && _endTime!.isBefore(_startTime)) {
       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('La fin doit être après le début')));
       return;
    }

    final entry = SleepRecordsCompanion.insert(
      babyId: babyId,
      startTime: _startTime,
      endTime: drift.Value(_endTime),
      notes: drift.Value(_notesController.text),
      isSynced: const drift.Value(false),
    );

    await db.addSleepRecord(entry);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Dodo enregistré ! 💤')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sommeil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              title: const Text('Début du dodo'),
              subtitle: Text(DateFormat('dd/MM/yyyy HH:mm').format(_startTime)),
              trailing: const Icon(Icons.access_time),
              onTap: () => _selectTime(true),
              tileColor: Colors.grey[100],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 15),
            ListTile(
              title: const Text('Fin du dodo (Optionnel)'),
              subtitle: Text(_endTime != null ? DateFormat('dd/MM/yyyy HH:mm').format(_endTime!) : 'En cours...'),
              trailing: const Icon(Icons.access_time),
              onTap: () => _selectTime(false),
              tileColor: Colors.grey[100],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            
            const SizedBox(height: 20),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveSleep,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.gold,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Enregistrer', style: TextStyle(fontSize: 18, color: Colors.black)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
