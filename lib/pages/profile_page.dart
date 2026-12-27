import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 15),
          const CircleAvatar(
            radius: 48,
            backgroundColor: Color(0xFFFFE8D5),
            child: Icon(
              Icons.person,
              size: 55,
              color: AppTheme.primaryOrange,
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'QuickBite Customer',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text(
              'customer@example.com',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 28),
          _profileOption(
            Icons.person_outline,
            'Edit Profile',
            'Update your personal details',
            () => _showMessage(context, 'Edit Profile coming soon!'),
          ),
          _profileOption(
            Icons.location_on_outlined,
            'Saved Addresses',
            'Manage your delivery addresses',
            () => _showMessage(context, 'Saved Addresses coming soon!'),
          ),
          _profileOption(
            Icons.shopping_bag_outlined,
            'My Orders',
            'View your previous orders',
            () => _showMessage(context, 'Open My Orders from the dashboard.'),
          ),
          _profileOption(
            Icons.help_outline,
            'Help & Support',
            'Get help with your orders',
            () => _showMessage(context, 'Help & Support coming soon!'),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () {
              _showMessage(context, 'Logout is not connected yet.');
            },
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.all(14),
              side: const BorderSide(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _profileOption(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryOrange, size: 28),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  static void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}