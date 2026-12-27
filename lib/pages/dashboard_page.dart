import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'address_page.dart';
import 'restaurant_detail_page.dart';
import 'orders_page.dart';
import 'favourites_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String deliveryAddress = 'Koteshwor, Narephat';

  Future<void> changeAddress() async {
    final address = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const AddressPage()),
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

  void openPage(int index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const OrdersPage()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavouritesPage()),
      );
    } else if (index == 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile coming soon!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final restaurants = [
      {
        'name': 'Newari Kitchen',
        'food': 'Momo, Newari Food',
        'rating': '4.8',
        'time': '20-30 min',
        'color': Colors.orange,
      },
      {
        'name': 'Pizza Corner',
        'food': 'Pizza, Italian',
        'rating': '4.6',
        'time': '25-35 min',
        'color': Colors.red,
      },
      {
        'name': 'Burger House',
        'food': 'Burger, Fast Food',
        'rating': '4.5',
        'time': '15-25 min',
        'color': Colors.brown,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        title: const Text('QuickBite'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Deliver to',
            style: TextStyle(color: Colors.grey),
          ),
          InkWell(
            onTap: changeAddress,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: AppTheme.primaryOrange,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      deliveryAddress,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search food or restaurants',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE8D5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hungry?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text('Enjoy delicious food delivered to your door!'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Categories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _category(Icons.ramen_dining, 'Momo'),
              _category(Icons.local_pizza, 'Pizza'),
              _category(Icons.lunch_dining, 'Burger'),
              _category(Icons.rice_bowl, 'Biryani'),
              _category(Icons.local_cafe, 'Drinks'),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Popular Restaurants',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...restaurants.map(
            (restaurant) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => openRestaurant(
                  restaurant['name'] as String,
                  restaurant['food'] as String,
                  restaurant['rating'] as String,
                  restaurant['time'] as String,
                  restaurant['color'] as Color,
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: CircleAvatar(
                    backgroundColor:
                        (restaurant['color'] as Color).withValues(alpha: 0.12),
                    child: Icon(
                      Icons.restaurant,
                      color: restaurant['color'] as Color,
                    ),
                  ),
                  title: Text(
                    restaurant['name'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${restaurant['food']}\n★ ${restaurant['rating']}  •  ${restaurant['time']}',
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppTheme.primaryOrange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: openPage,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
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

  Widget _category(IconData icon, String name) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xFFFFE8D5),
          child: Icon(icon, color: AppTheme.primaryOrange),
        ),
        const SizedBox(height: 6),
        Text(name, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}