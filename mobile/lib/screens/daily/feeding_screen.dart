import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:async';
import 'package:drift/drift.dart' as drift;
import '../../services/database_helper.dart';
import '../../utils/theme.dart';

class FeedingScreen extends ConsumerStatefulWidget {
  const FeedingScreen({super.key});

  @override
  ConsumerState<FeedingScreen> createState() => _FeedingScreenState();
}

class _FeedingScreenState extends ConsumerState<FeedingScreen> {
  String _type = 'breast'; // breast, bottle, solid
  String? _side = 'left'; // left, right, both
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  // Timer for breastfeeding
  Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  String _elapsedTime = '00:00';

  @override
  void dispose() {
    _timer?.cancel();
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      _stopwatch.start();
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          _elapsedTime = _formatTime(_stopwatch.elapsed);
        });
      });
    });
  }

  void _stopTimer() {
    setState(() {
      _stopwatch.stop();
      _timer?.cancel();
    });
  }

  void _resetTimer() {
    _stopTimer();
    _stopwatch.reset();
    setState(() {
      _elapsedTime = '00:00';
    });
  }

  String _formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }

  Future<void> _saveFeeding() async {
    // Basic validation
    // In a real app, we would get the selected baby ID properly
    // For now, let's fetch the first baby ID or handle user selection if multiple babies
    final db = ref.read(databaseProvider);
    final babies = await db.getAllBabies(); // Use future to get list
    if (babies.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Aucun bébé sélectionné')));
      return;
    }
    final babyId = babies.first.id; // Default to first baby for MVP

    final entry = FeedingsCompanion.insert(
      babyId: babyId,
      type: _type,
      side: _type == 'breast' ? drift.Value(_side) : const drift.Value.absent(),
      quantity: _quantityController.text.isNotEmpty 
          ? drift.Value(double.parse(_quantityController.text)) 
          : const drift.Value.absent(),
      startTime: DateTime.now().subtract(_stopwatch.elapsed), // Approximation if using timer
      endTime: _type == 'breast' ? drift.Value(DateTime.now()) : const drift.Value.absent(),
      notes: drift.Value(_notesController.text),
      isSynced: const drift.Value(false),
    );

    await db.addFeeding(entry);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Repas enregistré !')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alimentation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Type Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildTypeButton('breast', 'Allaitement', FontAwesomeIcons.personBreastfeeding),
                _buildTypeButton('bottle', 'Biberon', FontAwesomeIcons.bottleWater),
                _buildTypeButton('solid', 'Solide', FontAwesomeIcons.bowlFood),
              ],
            ),
            const SizedBox(height: 20),

            if (_type == 'breast') ...[
              Text(_elapsedTime, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _stopwatch.isRunning ? _stopTimer : _startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _stopwatch.isRunning ? Colors.red : Colors.green,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(24),
                    ),
                    child: Icon(_stopwatch.isRunning ? Icons.pause : Icons.play_arrow, size: 32, color: Colors.white),
                  ),
                  const SizedBox(width: 20),
                  IconButton(onPressed: _resetTimer, icon: const Icon(Icons.refresh, size: 32)),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSideButton('left', 'Gauche'),
                  const SizedBox(width: 10),
                  _buildSideButton('right', 'Droite'),
                  const SizedBox(width: 10),
                  _buildSideButton('both', 'Les deux'),
                ],
              ),
            ],

            if (_type == 'bottle' || _type == 'solid') ...[
              TextField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantité (ml ou g)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],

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
                onPressed: _saveFeeding,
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

  Widget _buildTypeButton(String value, String label, IconData icon) {
    bool isSelected = _type == value;
    return GestureDetector(
      onTap: () => setState(() => _type = value),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: isSelected ? AppTheme.gold : Colors.grey[200],
            child: Icon(icon, color: isSelected ? Colors.white : Colors.grey),
          ),
          const SizedBox(height: 5),
          Text(label, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Widget _buildSideButton(String value, String label) {
    bool isSelected = _side == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool selected) {
        setState(() {
          _side = value;
        });
      },
    );
  }
}
