import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/flower_provider.dart';
import '../widgets/flower_card.dart';
import 'flower_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bunga Favorit'),
      ),
      body: Consumer<FlowerProvider>(
        builder: (context, provider, child) {
          if (provider.favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 100,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada bunga favorit',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap ikon hati pada bunga untuk menambahkannya',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.favorites.length,
            itemBuilder: (context, index) {
              final flower = provider.favorites[index];
              return FlowerCard(
                flower: flower,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FlowerDetailScreen(flower: flower),
                    ),
                  );
                },
                onFavorite: () {
                  provider.toggleFavorite(flower);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${flower.name} dihapus dari favorit'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}