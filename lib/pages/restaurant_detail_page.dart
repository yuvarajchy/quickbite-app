import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'cart_page.dart';

class RestaurantDetailPage extends StatefulWidget {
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
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  final List<Map<String, dynamic>> menu = [
    {'name': 'Steamed Momo', 'price': 150},
    {'name': 'Fried Momo', 'price': 180},
    {'name': 'Chowmein', 'price': 160},
  ];

  final Map<String, int> cart = {};

  int get totalItems =>
      cart.values.fold(0, (total, quantity) => total + quantity);

  int get totalPrice {
    int total = 0;

    for (var item in menu) {
      total += (cart[item['name']] ?? 0) * (item['price'] as int);
    }

    return total;
  }

  void addToCart(String name) {
    setState(() {
      cart[name] = (cart[name] ?? 0) + 1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name added to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void openCart() {
    final selectedItems = menu
        .where((item) => (cart[item['name']] ?? 0) > 0)
        .map(
          (item) => {
            'name': item['name'],
            'price': item['price'],
            'quantity': cart[item['name']]!,
          },
        )
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CartPage(items: selectedItems)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        title: Text(
          widget.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Badge(
                label: Text('$totalItems'),
                isLabelVisible: totalItems > 0,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 175,
            decoration: BoxDecoration(
              color: widget.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(Icons.restaurant, size: 85, color: widget.color),
          ),
          const SizedBox(height: 18),
          Text(
            widget.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            widget.food,
            style: const TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.orange, size: 20),
              const SizedBox(width: 5),
              Text(widget.rating),
              const SizedBox(width: 18),
              const Icon(Icons.access_time, color: Colors.grey, size: 19),
              const SizedBox(width: 5),
              Text(widget.time),
            ],
          ),
          const SizedBox(height: 28),
          const Text(
            'Our Menu',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...menu.map((item) {
            final String name = item['name'];
            final int price = item['price'];
            final int quantity = cart[name] ?? 0;

            return Card(
              color: Colors.white,
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: widget.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.fastfood, color: widget.color),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Rs. $price',
                            style: const TextStyle(
                              color: AppTheme.primaryOrange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (quantity > 0)
                      Text(
                        '$quantity × ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ElevatedButton(
                      onPressed: () => addToCart(name),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryOrange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      child: const Text('+ Add'),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          const Text(
            'Menu items and prices are sample data.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
      bottomNavigationBar: totalItems == 0
          ? null
          : Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('$totalItems item(s)'),
                          Text(
                            'Rs. $totalPrice',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryOrange,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: openCart,
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text('View Cart'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryOrange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
