import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class FavouritesPage extends StatelessWidget {
  final List<Map<String, dynamic>> favourites;
  final void Function(Map<String, dynamic>) onRemove;

  const FavouritesPage({
    super.key,
    required this.favourites,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        title: const Text(
          'My Favourites',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppTheme.primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: favourites.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFE8D5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border_rounded,
                        size: 55,
                        color: AppTheme.primaryOrange,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'No favourites yet!',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.darkText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tap the heart on a restaurant to save it.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Color(0xFF777777)),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favourites.length,
              itemBuilder: (context, index) {
                final restaurant = favourites[index];

                return Card(
                  color: Colors.white,
                  elevation: 1,
                  shadowColor: Colors.black12,
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    leading: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE8D5),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        restaurant['icon'] as IconData? ??
                            Icons.restaurant_rounded,
                        size: 30,
                        color: AppTheme.primaryOrange,
                      ),
                    ),
                    title: Text(
                      restaurant['name'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.darkText,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${restaurant['food']}\n★ ${restaurant['rating']}  •  ${restaurant['time']}',
                        style: const TextStyle(
                          height: 1.5,
                          fontSize: 13,
                          color: Color(0xFF777777),
                        ),
                      ),
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      tooltip: 'Remove from favourites',
                      onPressed: () => onRemove(restaurant),
                      icon: const Icon(
                        Icons.favorite_rounded,
                        color: Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
