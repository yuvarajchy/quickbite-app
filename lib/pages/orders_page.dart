
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      {
        'restaurant': 'Newari Kitchen',
        'food': 'Steamed Momo',
        'status': 'Delivered',
        'price': 'Rs. 300',
        'icon': Icons.check_circle_outline,
      },
      {
        'restaurant': 'Pizza Corner',
        'food': 'Cheese Pizza',
        'status': 'On the Way',
        'price': 'Rs. 550',
        'icon': Icons.delivery_dining,
      },
      {
        'restaurant': 'Burger House',
        'food': 'Chicken Burger',
        'status': 'Preparing',
        'price': 'Rs. 250',
        'icon': Icons.restaurant,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          final status = order['status'] as String;

          final statusColor = status == 'Delivered'
              ? Colors.green
              : status == 'On the Way'
                  ? Colors.blue
                  : AppTheme.primaryOrange;

          return Card(
            color: Colors.white,
            elevation: 2,
            shadowColor: Colors.black12,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE8D5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          order['icon'] as IconData,
                          color: AppTheme.primaryOrange,
                          size: 29,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order['restaurant'] as String,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.darkText,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              order['food'] as String,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        order['price'] as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.darkText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(height: 1),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.circle,
                        size: 10,
                        color: statusColor,
                      ),
                      const SizedBox(width: 7),
                      Text(
                        status,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.receipt_long_outlined,
                        size: 18,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        'Order details',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
