import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock user data for UI preview
    const String userName = 'Damian Wayne';
    const String userEmail = 'damianwaynehere@gmail.com';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Profile', style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w900)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF10B981),
              child: Icon(LucideIcons.user, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(userName, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text(userEmail, style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),

            _buildProfileOption(LucideIcons.settings, 'Settings', () {}),
            _buildProfileOption(LucideIcons.history, 'Scan History', () {}),
            _buildProfileOption(LucideIcons.helpCircle, 'Help & Support', () {}),
            const Spacer(),

            ElevatedButton.icon(
              onPressed: () {
                debugPrint('User logged out (UI Only)');
              },
              icon: const Icon(LucideIcons.logOut),
              label: const Text('Log Out'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade50,
                foregroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 60),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.grey),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(LucideIcons.chevronRight, size: 18, color: Colors.grey),
    );
  }
}