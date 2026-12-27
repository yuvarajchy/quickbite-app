
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      ['Newari Kitchen', 'Steamed Momo', 'Delivered', 'Rs. 300'],
      ['Pizza Corner', 'Cheese Pizza', 'On the way', 'Rs. 550'],
      ['Burger House', 'Chicken Burger', 'Preparing', 'Rs. 250'],
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFFE8D5),
                child: Icon(
                  Icons.shopping_bag_outlined,
                  color: AppTheme.primaryOrange,
                ),
              ),
              title: Text(
                order[0],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${order[1]}\n${order[2]}',
                ),
              ),
              isThreeLine: true,
              trailing: Text(
                order[3],
                style: const TextStyle(
                  color: AppTheme.buttonRed,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
