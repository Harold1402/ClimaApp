
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/weather_provider.dart';

class FavoritesScreen extends StatelessWidget {
  final VoidCallback onCitySelected;

  const FavoritesScreen({
    super.key,
    required this.onCitySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FC),
      appBar: AppBar(
        title: const Text(
          'Mis ciudades favoritas',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF174B87),
          ),
        ),
        backgroundColor: const Color(0xFFF2F6FC),
        elevation: 0,
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, child) {
          if (provider.favorites.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: Colors.blueGrey,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'No tienes ciudades favoritas',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Busca una ciudad y agrégala a favoritos.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.blueGrey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.favorites.length,
            itemBuilder: (context, index) {
              final city = provider.favorites[index];

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  leading: const Icon(
                    Icons.location_city,
                    color: Color(0xFF2878D0),
                    size: 32,
                  ),
                  title: Text(
                    city.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(city.country),
                  onTap: () async {
                    await provider.selectCity(city);
                    onCitySelected();
                  },
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
                    tooltip: 'Eliminar de favoritos',
                    onPressed: () {
                      provider.toggleFavorite(city);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
