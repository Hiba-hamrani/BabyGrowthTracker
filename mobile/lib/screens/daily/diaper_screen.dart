import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import '../../services/database_helper.dart';
import '../../utils/theme.dart';

class DiaperScreen extends ConsumerStatefulWidget {
  const DiaperScreen({super.key});

  @override
  ConsumerState<DiaperScreen> createState() => _DiaperScreenState();
}

class _DiaperScreenState extends ConsumerState<DiaperScreen> {
  DateTime _time = DateTime.now();
  String _type = 'urine'; // urine, stool, mixed
  final TextEditingController _notesController = TextEditingController();

  // Simple texture/color selection could be added here
  // For MVP, we stick to type and notes

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectTime() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _time,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      if (!mounted) return;
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_time),
      );
      if (pickedTime != null) {
        setState(() {
          _time = DateTime(pickedDate.year, pickedDate.month, pickedDate.day, pickedTime.hour, pickedTime.minute);
        });
      }
    }
  }

  Future<void> _saveDiaper() async {
    final db = ref.read(databaseProvider);
    final babies = await db.getAllBabies();
    if (babies.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Aucun bébé sélectionné')));
      return;
    }
    final babyId = babies.first.id;

    final entry = DiaperChangesCompanion.insert(
      babyId: babyId,
      time: _time,
      type: _type,
      notes: drift.Value(_notesController.text),
      isSynced: const drift.Value(false),
    );

    await db.addDiaperChange(entry);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Couche enregistrée ! 💩')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Couches')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              title: const Text('Heure du change'),
              subtitle: Text(DateFormat('dd/MM/yyyy HH:mm').format(_time)),
              trailing: const Icon(Icons.access_time),
              onTap: _selectTime,
              tileColor: Colors.grey[100],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildTypeButton('urine', 'Pipi', FontAwesomeIcons.droplet, Colors.yellow[700]!),
                _buildTypeButton('stool', 'Caca', FontAwesomeIcons.poo, Colors.brown),
                _buildTypeButton('mixed', 'Mixte', FontAwesomeIcons.layerGroup, Colors.orange),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (Texture, Couleur...)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveDiaper,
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

  Widget _buildTypeButton(String value, String label, IconData icon, Color color) {
    bool isSelected = _type == value;
    return GestureDetector(
      onTap: () => setState(() => _type = value),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: isSelected ? AppTheme.gold : Colors.grey[200],
            child: Icon(icon, color: isSelected ? Colors.white : color, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
