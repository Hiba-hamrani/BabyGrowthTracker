import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_provider.dart';
import '../widgets/custom_drawer.dart';
import '../services/l10n.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(L10n.t(context, 'profile_settings')),
        centerTitle: true,
        backgroundColor: const Color(0xFFE91E63),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      drawer: const CustomDrawer(currentScreen: 'profile'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.only(bottom: 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE91E63), Color(0xFFF06292)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x33E91E63),
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: const Color(0xFFFFF0F5),
                        child: Text(
                          (authState.userName ?? "P")[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFE91E63),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      authState.userName ?? "Parent",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      authState.userEmail ?? "parent@exemple.com",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),

            // Settings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(context, L10n.t(context, 'account')),
                  _buildSettingsTile(
                    context,
                    icon: Icons.person_outline,
                    title: L10n.t(context, 'edit_profile'),
                    onTap: () => _showEditProfileDialog(context, ref, authState.userName),
                  ),
                  _buildSettingsTile(
                    context,
                    icon: Icons.lock_outline,
                    title: L10n.t(context, 'change_password'),
                    onTap: () => _showChangePasswordDialog(context, ref),
                  ),
                  
                  const SizedBox(height: 24),
                  _buildSectionHeader(context, L10n.t(context, 'preferences')),
                  _buildSettingsTile(
                    context,
                    icon: Icons.notifications_outlined,
                    title: L10n.t(context, 'notifications'),
                    trailing: Switch(
                      value: true, 
                      onChanged: (val) {},
                      activeTrackColor: const Color(0xFFE91E63),
                    ),
                  ),
                  _buildSettingsTile(
                    context,
                    icon: Icons.language,
                    title: L10n.t(context, 'language'),
                    subtitle: ref.watch(languageProvider),
                    onTap: () => _showLanguageDialog(context, ref),
                  ),
                  
                  const SizedBox(height: 24),
                  _buildSectionHeader(context, L10n.t(context, 'others')),
                  _buildSettingsTile(
                    context,
                    icon: Icons.info_outline,
                    title: L10n.t(context, 'about'),
                    trailing: const Text('v1.0.0', style: TextStyle(color: Colors.grey)),
                    onTap: () {},
                  ),
                  
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ref.read(authProvider.notifier).logout();
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      icon: const Icon(Icons.logout, color: Colors.red),
                      label: Text(L10n.t(context, 'logout')),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.05),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFE91E63).withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFFE91E63), size: 22),
        ),
        title: Text(
          title, 
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, WidgetRef ref, String? currentName) {
    final nameController = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(L10n.t(context, 'edit_profile')),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(labelText: L10n.t(context, 'name')),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(L10n.t(context, 'cancel'))),
          ElevatedButton(
            onPressed: () async {
              final newName = nameController.text.trim();
              if (newName.isNotEmpty) {
                final success = await ref.read(authProvider.notifier).updateProfile(newName);
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(L10n.t(context, success ? 'profile_updated' : 'profile_update_error'))),
                  );
                }
              }
            },
            child: Text(L10n.t(context, 'save')),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context, WidgetRef ref) {
    // ... existing implementation ...
    final currentController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(L10n.t(context, 'change_password')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentController,
              decoration: InputDecoration(labelText: L10n.t(context, 'current_password')),
              obscureText: true,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: newController,
              decoration: InputDecoration(labelText: L10n.t(context, 'new_password')),
              obscureText: true,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: confirmController,
              decoration: InputDecoration(labelText: L10n.t(context, 'confirm_password')),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(L10n.t(context, 'cancel'))),
          ElevatedButton(
            onPressed: () async {
              final error = await ref.read(authProvider.notifier).updatePassword(
                currentController.text, 
                newController.text, 
                confirmController.text
              );
              
              if (context.mounted) {
                if (error == null) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(L10n.t(context, 'password_changed'))),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error), backgroundColor: Colors.red),
                  );
                }
              }
            },
            child: Text(L10n.t(context, 'save')),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(L10n.t(context, 'select_language')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Français'),
              trailing: ref.watch(languageProvider) == 'Français' ? const Icon(Icons.check, color: Color(0xFFE91E63)) : null,
              onTap: () {
                ref.read(languageProvider.notifier).setLanguage('Français');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('English'),
              trailing: ref.watch(languageProvider) == 'English' ? const Icon(Icons.check, color: Color(0xFFE91E63)) : null,
              onTap: () {
                ref.read(languageProvider.notifier).setLanguage('English');
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(L10n.t(context, 'lang_changed_sim'))),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
