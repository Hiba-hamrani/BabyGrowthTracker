import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../screens/baby_list_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/health_screen.dart';
import '../screens/growth_screen.dart';
import '../screens/milestones_screen.dart';
import '../screens/add_baby_screen.dart';
import '../screens/photo_gallery_screen.dart';
import '../services/auth_provider.dart';
import '../services/sync_service.dart';
import '../services/database_helper.dart';
import '../services/l10n.dart';

class CustomDrawer extends ConsumerWidget {
  final String currentScreen;
  
  const CustomDrawer({super.key, this.currentScreen = ''});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final syncState = ref.watch(syncProvider);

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
    
    return Drawer(
      child: Column(
        children: [
          // Gradient Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 24,
              bottom: 24,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE91E63), Color(0xFFF06292)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.white,
                  child: Text(
                    (authState.userName ?? "P")[0].toUpperCase(),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE91E63),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  authState.userName ?? "Parent",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            syncState.lastSyncTime != null ? Icons.cloud_done : Icons.cloud_off,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            syncState.lastSyncTime ?? L10n.t(context, 'not_synced'),
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              children: [
                _buildMenuItem(
                  context,
                  icon: Icons.dashboard_outlined,
                  label: L10n.t(context, 'dashboard'),
                  isSelected: currentScreen == 'dashboard',
                  onTap: () {
                    Navigator.pop(context); // Close drawer
                    if (currentScreen != 'dashboard') {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    }
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.child_care_outlined,
                  label: L10n.t(context, 'my_babies'),
                  isSelected: currentScreen == 'babies',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const BabyListScreen()));
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.medical_services_outlined,
                  label: L10n.t(context, 'health_vaccines'),
                  isSelected: currentScreen == 'health',
                  onTap: () => _handleSmartNavigation(context, ref, 'health'),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.show_chart_outlined,
                  label: L10n.t(context, 'growth'),
                  isSelected: currentScreen == 'growth',
                  onTap: () => _handleSmartNavigation(context, ref, 'growth'),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.star_outline,
                  label: L10n.t(context, 'milestones'),
                  isSelected: currentScreen == 'milestones',
                  onTap: () => _handleSmartNavigation(context, ref, 'milestones'),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.photo_library_outlined,
                  label: L10n.t(context, 'photo_gallery'),
                  isSelected: currentScreen == 'photos',
                  onTap: () => _handleSmartNavigation(context, ref, 'photos'),
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.settings_outlined,
                  label: L10n.t(context, 'profile_settings'),
                  isSelected: currentScreen == 'profile',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
                  },
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.sync,
                  label: L10n.t(context, 'sync'),
                  isSelected: false,
                  trailing: syncState.isSyncing
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : null,
                  onTap: () async {
                    Navigator.pop(context);
                    ref.read(syncProvider.notifier).syncData();
                  },
                ),
              ],
            ),
          ),
          
          // Logout Button...
          Container(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(authProvider.notifier).logout();
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.logout, color: Colors.red),
                label: Text(
                  L10n.t(context, 'logout'),
                  style: const TextStyle(color: Colors.red),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleSmartNavigation(BuildContext context, WidgetRef ref, String feature) async {
    Navigator.pop(context); // Close drawer
    final database = ref.read(databaseProvider);
    final babies = await database.getAllBabies();

    if (babies.isEmpty) {
      if (context.mounted) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const AddBabyScreen()));
      }
      return;
    }

    if (babies.length == 1) {
      if (context.mounted) {
        _navigateToFeature(context, babies.first.id, feature, babies.first.name);
      }
      return;
    }

    // Multiple babies: Show selection dialog
    if (context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(L10n.t(context, 'select_baby')),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: babies.length,
              itemBuilder: (context, index) {
                final baby = babies[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: baby.gender == 'F' ? Colors.pink.shade100 : Colors.blue.shade100,
                    child: Text(baby.name[0]),
                  ),
                  title: Text(baby.name),
                  onTap: () {
                    Navigator.pop(context);
                    _navigateToFeature(context, baby.id, feature, baby.name);
                  },
                );
              },
            ),
          ),
        ),
      );
    }
  }

  void _navigateToFeature(BuildContext context, int babyId, String feature, [String? babyName]) {
    Widget screen;
    final name = babyName ?? L10n.t(context, 'baby_fallback');
    switch (feature) {
      case 'health':
        screen = HealthScreen(babyId: babyId);
        break;
      case 'growth':
        screen = GrowthScreen(babyId: babyId);
        break;
      case 'milestones':
        screen = MilestonesScreen(babyId: babyId);
        break;
      case 'photos':
        screen = PhotoGalleryScreen(babyId: babyId, babyName: name);
        break;
      default:
        return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isSelected,
    Widget? trailing,
  }) {
    final color = isSelected ? const Color(0xFFE91E63) : Colors.black87;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE91E63).withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          label, 
          style: TextStyle(
            color: color,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: trailing, // removed chevron for cleaner look on selected
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
