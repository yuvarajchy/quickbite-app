
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'address_page.dart';
import 'restaurant_detail_page.dart';
import 'orders_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
  
}

class _DashboardPageState extends State<DashboardPage> {
  String deliveryAddress = 'Koteshwor, Narephat';

  Future<void> changeAddress() async {
    final address = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddressPage()),
    );

    if (address != null) {
      setState(() => deliveryAddress = address);
    }
  }

  void openRestaurant(
    String name,
    String food,
    String rating,
    String time,
    Color color,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantDetailPage(
          name: name,
          food: food,
          rating: rating,
          time: time,
          color: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFFFFE8D5),
                    child: Icon(
                      Icons.location_on,
                      color: AppTheme.primaryOrange,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: InkWell(
                      onTap: changeAddress,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Deliver to',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  deliveryAddress,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                color: AppTheme.primaryOrange,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.notifications_none,
                      color: AppTheme.darkText,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Text(
                'What would you like to eat?',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search food or restaurant...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppTheme.buttonRed,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hungry?',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Free Delivery\non your first order!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.delivery_dining,
                      color: Colors.white,
                      size: 55,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              sectionTitle('Categories'),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  category('Momo', Icons.rice_bowl, Colors.deepOrange),
                  category('Pizza', Icons.local_pizza, Colors.red),
                  category('Burger', Icons.lunch_dining, Colors.blue),
                  category('Biryani', Icons.dinner_dining, Colors.purple),
                  category('Drinks', Icons.local_cafe, Colors.green),
                ],
              ),
              const SizedBox(height: 28),
              sectionTitle('Popular Restaurants'),
              const SizedBox(height: 14),
              restaurant(
                'Newari Kitchen',
                'Newari Momo • Nepali',
                '4.8',
                '30–40 min',
                Colors.deepOrange,
              ),
              const SizedBox(height: 14),
              restaurant(
                'Pizza Corner',
                'Pizza • Italian',
                '4.6',
                '25–30 min',
                Colors.red,
              ),
              const SizedBox(height: 14),
              restaurant(
                'Burger House',
                'Burger • Fast Food',
                '4.7',
                '20–30 min',
                Colors.brown,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: AppTheme.buttonRed,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const OrdersPage(),
              ),
            );
          } else if (index != 0) {
            const pages = ['Home', 'Orders', 'Favourites', 'Profile'];
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${pages[index]} coming soon!')),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  static Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
        color: AppTheme.darkText,
      ),
    );
  }

  Widget restaurant(
    String name,
    String food,
    String rating,
    String time,
    Color color,
  ) {
    return InkWell(
      onTap: () => openRestaurant(name, food, rating, time, color),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Row(
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.restaurant, color: color, size: 40),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    food,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '★ $rating   •   $time',
                    style: const TextStyle(
                      color: AppTheme.buttonRed,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  static Widget category(String name, IconData icon, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color, size: 27),
        ),
        const SizedBox(height: 7),
        Text(name, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}
