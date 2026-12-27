
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RestaurantDetailPage extends StatelessWidget {
  final String name;
  final String food;
  final String rating;
  final String time;
  final Color color;

  const RestaurantDetailPage({
    super.key,
    required this.name,
    required this.food,
    required this.rating,
    required this.time,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final menu = [
      {'name': 'Steamed Momo', 'price': 'Rs. 150'},
      {'name': 'Fried Momo', 'price': 'Rs. 180'},
      {'name': 'Chowmein', 'price': 'Rs. 160'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.restaurant, size: 80, color: color),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(food, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Text('★ $rating  •  $time'),
          const SizedBox(height: 26),
          const Text(
            'Menu',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...menu.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.12),
                  child: Icon(Icons.fastfood, color: color),
                ),
                title: Text(item['name']!),
                subtitle: Text(item['price']!),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Menu items and prices are sample data.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
