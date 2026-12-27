
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'address_page.dart';
import 'restaurant_detail_page.dart';
import 'orders_page.dart';
import 'favourites_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;
  String deliveryAddress = 'Koteshwor, Narephat';
  String selectedCategory = 'All';
  String searchText = '';

  final TextEditingController searchController = TextEditingController();

  final categories = [
    {'name': 'All', 'icon': Icons.grid_view},
    {'name': 'Momo', 'icon': Icons.ramen_dining},
    {'name': 'Pizza', 'icon': Icons.local_pizza},
    {'name': 'Burger', 'icon': Icons.lunch_dining},
    {'name': 'Biryani', 'icon': Icons.rice_bowl},
    {'name': 'Drinks', 'icon': Icons.local_cafe},
  ];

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
    {
      'name': 'Biryani House',
      'food': 'Biryani, Rice',
      'rating': '4.7',
      'time': '25-35 min',
      'color': Colors.green,
    },
    {
      'name': 'Fresh Drinks',
      'food': 'Juice, Drinks',
      'rating': '4.4',
      'time': '10-20 min',
      'color': Colors.purple,
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> changeAddress() async {
    final address = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const AddressPage()),
    );

    if (address != null) {
      setState(() => deliveryAddress = address);
    }
  }

  void openRestaurant(Map<String, dynamic> restaurant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantDetailPage(
          name: restaurant['name'] as String,
          food: restaurant['food'] as String,
          rating: restaurant['rating'] as String,
          time: restaurant['time'] as String,
          color: restaurant['color'] as Color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHome(),
      const OrdersPage(),
      const FavouritesPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: AppTheme.primaryOrange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => selectedIndex = index),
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

  Widget buildHome() {
    final filteredRestaurants = restaurants.where((restaurant) {
      final name = (restaurant['name'] as String).toLowerCase();
      final food = (restaurant['food'] as String).toLowerCase();
      final category = selectedCategory.toLowerCase();
      final search = searchText.toLowerCase();

      final matchesCategory =
          selectedCategory == 'All' || food.contains(category);
      final matchesSearch = name.contains(search) || food.contains(search);

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        title: const Text('QuickBite'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Deliver to', style: TextStyle(color: Colors.grey)),
          InkWell(
            onTap: changeAddress,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: AppTheme.primaryOrange),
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
            controller: searchController,
            onChanged: (value) => setState(() => searchText = value),
            decoration: InputDecoration(
              hintText: 'Search food or restaurants',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchText.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        setState(() => searchText = '');
                      },
                    ),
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
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: categories.map((category) {
                final name = category['name'] as String;
                final isSelected = selectedCategory == name;

                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = name),
                  child: Container(
                    width: 72,
                    margin: const EdgeInsets.only(right: 10),
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: isSelected
                              ? AppTheme.primaryOrange
                              : const Color(0xFFFFE8D5),
                          child: Icon(
                            category['icon'] as IconData,
                            color: isSelected
                                ? Colors.white
                                : AppTheme.primaryOrange,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(name, style: const TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            selectedCategory == 'All'
                ? 'Popular Restaurants'
                : '$selectedCategory Restaurants',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (filteredRestaurants.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off,
                    size: 60,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'No restaurants found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Try another food name or select a different category.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {
                      searchController.clear();
                      setState(() {
                        searchText = '';
                        selectedCategory = 'All';
                      });
                    },
                    child: const Text('Clear search and filters'),
                  ),
                ],
              ),
            )
          else
            ...filteredRestaurants.map(
              (restaurant) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => openRestaurant(restaurant),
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
    );
  }
}
