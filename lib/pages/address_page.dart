
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    const addresses = [
      'Koteshwor, Narephat',
      'Baneshwor, Kathmandu',
      'Lalitpur, Nepal',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Select address')),
      body: ListView.builder(
        itemCount: addresses.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.location_on),
            title: Text(addresses[index]),
            onTap: () => Navigator.pop(context, addresses[index]),
          );
        },
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String deliveryAddress = 'Koteshwor, Narephat';

  Future<void> selectAddress() async {
    final address = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) =>  AddressPage(),
      ),
    );

    if (address != null) {
      setState(() {
        deliveryAddress = address;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Deliver to',
                style: TextStyle(fontSize: 13),
              ),
              InkWell(
                onTap: selectAddress,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        deliveryAddress,
                        style: const TextStyle(
                          fontSize: 15,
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
              ),
              const SizedBox(height: 12),

              TextField(
                style: const TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Search food or restaurant...',
                  hintStyle: const TextStyle(fontSize: 14),
                  prefixIcon: const Icon(Icons.search, size: 22),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 14),
                  border: InputBorder.none,
                ),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.buttonRed,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Free Delivery\non your first order!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        foregroundColor: AppTheme.buttonRed,
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                      child: const Text(
                        'Order now',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  category('Momo', Colors.deepOrange),
                  category('Pizza', Colors.red),
                  category('Burger', Colors.blue),
                  category('Biryani', Colors.purple),
                  category('Drinks', Colors.green),
                ],
              ),
              const SizedBox(height: 26),

              const Text(
                'Popular Restaurants',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),

              restaurant(
                'Newari Kitchen',
                'Newari Momo',
                '4.8',
                '30 - 40 min',
                Colors.deepOrange,
              ),
              const SizedBox(height: 12),
              restaurant(
                'Pizza Corner',
                'Pizza Italian',
                '4.6',
                '25 - 30 min',
                Colors.red,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: AppTheme.buttonRed,
        unselectedItemColor: Colors.black87,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        iconSize: 25,
        onTap: (index) {
          if (index != 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${['Home', 'Orders', 'Favourites', 'Profile'][index]} coming soon!',
                ),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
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

  static Widget category(String name, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 23,
          backgroundColor: color,
        ),
        const SizedBox(height: 7),
        Text(
          name,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  static Widget restaurant(
    String name,
    String food,
    String rating,
    String time,
    Color color,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(
              Icons.restaurant,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  food,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 7),
                Text(
                  '★ $rating  |  $time  |  Open now',
                  style: const TextStyle(
                    color: AppTheme.buttonRed,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
