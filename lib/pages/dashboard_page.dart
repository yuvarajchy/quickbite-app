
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
  final List<Map<String, dynamic>> favouriteRestaurants = [];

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

  void toggleFavourite(Map<String, dynamic> restaurant) {
    setState(() {
      final exists = favouriteRestaurants.any(
        (item) => item['name'] == restaurant['name'],
      );

      if (exists) {
        favouriteRestaurants.removeWhere(
          (item) => item['name'] == restaurant['name'],
        );
      } else {
        favouriteRestaurants.add(restaurant);
      }
    });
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
      FavouritesPage(
        favourites: favouriteRestaurants,
        onRemove: toggleFavourite,
      ),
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
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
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
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        title: const Text(
          'QuickBite',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Deliver to',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          InkWell(
            onTap: changeAddress,
            borderRadius: BorderRadius.circular(10),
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
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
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
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.all(14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFD9DDE3)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFD9DDE3)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: AppTheme.primaryOrange,
                ),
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
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkText,
                  ),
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
                  child: SizedBox(
                    width: 72,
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
                        Text(
                          name,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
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
              padding: const EdgeInsets.symmetric(
                vertical: 32,
                horizontal: 16,
              ),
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
                    style: TextStyle(color: Colors.grey.shade600),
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
            ...filteredRestaurants.map((restaurant) {
              final isFavourite = favouriteRestaurants.any(
                (item) => item['name'] == restaurant['name'],
              );
              final color = restaurant['color'] as Color;

              return Card(
                color: Colors.white,
                elevation: 2,
                shadowColor: Colors.black12,
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => openRestaurant(restaurant),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 66,
                          height: 66,
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.restaurant,
                            size: 34,
                            color: color,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                restaurant['name'] as String,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.darkText,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                restaurant['food'] as String,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 17,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    restaurant['rating'] as String,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Icon(
                                    Icons.access_time,
                                    size: 15,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 3),
                                  Expanded(
                                    child: Text(
                                      restaurant['time'] as String,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: isFavourite
                              ? 'Remove from favourites'
                              : 'Add to favourites',
                          icon: Icon(
                            isFavourite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: isFavourite ? Colors.red : Colors.grey,
                          ),
                          onPressed: () => toggleFavourite(restaurant),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
