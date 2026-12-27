import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FavouritesPage extends StatelessWidget {
  const FavouritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favourites = [
      ['Newari Kitchen', 'Momo, Newari Food', '4.8'],
      ['Pizza Corner', 'Pizza, Fast Food', '4.6'],
      ['Burger House', 'Burgers, Snacks', '4.5'],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favourites'),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favourites.length,
        itemBuilder: (context, index) {
          final restaurant = favourites[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFFE8D5),
                child: Icon(
                  Icons.restaurant,
                  color: AppTheme.primaryOrange,
                ),
              ),
              title: Text(
                restaurant[0],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${restaurant[1]}\n★ ${restaurant[2]}'),
              isThreeLine: true,
              trailing: const Icon(
                Icons.favorite,
                color: Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}