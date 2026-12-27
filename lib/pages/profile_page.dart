
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 10),
          Center(
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppTheme.primaryOrange,
                  width: 2,
                ),
              ),
              child: const CircleAvatar(
                radius: 45,
                backgroundColor: Color(0xFFFFE8D5),
                child: Icon(
                  Icons.person,
                  size: 52,
                  color: AppTheme.primaryOrange,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Center(
            child: Text(
              'QuickBite Customer',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
          ),
          const SizedBox(height: 5),
          const Center(
            child: Text(
              'customer@example.com',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Account Settings',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppTheme.darkText,
            ),
          ),
          const SizedBox(height: 12),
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
            () => _showMessage(
              context,
              'Open My Orders from the bottom navigation.',
            ),
          ),
          _profileOption(
            Icons.favorite_border,
            'My Favourites',
            'View your favourite restaurants',
            () => _showMessage(
              context,
              'Open My Favourites from the bottom navigation.',
            ),
          ),
          _profileOption(
            Icons.help_outline,
            'Help & Support',
            'Get help with your orders',
            () => _showMessage(context, 'Help & Support coming soon!'),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              _showMessage(context, 'Logout is not connected yet.');
            },
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text(
              'Logout',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.all(14),
              side: const BorderSide(color: Colors.red),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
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
      color: Colors.white,
      elevation: 1,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 6,
        ),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFFFE8D5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: AppTheme.primaryOrange,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Colors.grey,
        ),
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
