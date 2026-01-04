import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../widgets/custom_drawer.dart';
import '../../utils/theme.dart';
import 'feeding_screen.dart';
import 'sleep_screen.dart';
import 'diaper_screen.dart';
import 'summary_screen.dart';

class DailyTrackingScreen extends StatelessWidget {
  const DailyTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Suivi Quotidien'),
        backgroundColor: AppTheme.gold,
        foregroundColor: Colors.black,
      ),
      drawer: const CustomDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background_pattern.png'),
            fit: BoxFit.cover,
            opacity: 0.05,
          ),
        ),
        child: GridView.count(
          padding: const EdgeInsets.all(20),
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          children: [
            _buildMenuCard(
              context,
              'Alimentation',
              FontAwesomeIcons.bottleWater,
              Colors.orange,
              () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const FeedingScreen()));
              },
            ),
            _buildMenuCard(
              context,
              'Sommeil',
              FontAwesomeIcons.bed,
              Colors.indigo,
              () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SleepScreen()));
              },
            ),
            _buildMenuCard(
              context,
              'Couches',
              FontAwesomeIcons.poo, // Or baby icon
              Colors.brown,
              () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const DiaperScreen()));
              },
            ),
            _buildMenuCard(
              context,
              'Résumé',
              FontAwesomeIcons.chartBar,
              Colors.teal,
              () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SummaryScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
