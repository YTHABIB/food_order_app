import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/product_card.dart';
import 'home_screen.dart';
import 'product_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final List<Product> allProducts;
  final Set<String> favoriteIds;
  final Function(String) onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.allProducts,
    required this.favoriteIds,
    required this.onToggleFavorite,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final favoriteProducts = widget.allProducts
        .where((product) => widget.favoriteIds.contains(product.id))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('My Favorites', style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: favoriteProducts.isEmpty
          ? const Center(
        child: Text(
          'No favorites yet!\nTap the heart icon to add some.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: AppColors.textLight),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.70,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: favoriteProducts.length,
        itemBuilder: (context, index) {
          final product = favoriteProducts[index];

          return ProductCard(
            id: product.id,
            title: product.title,
            subtitle: product.subtitle,
            rating: product.rating,
            imageUrl: product.imageUrl,
            price: product.price,
            isFavorite: true,
            onFavoriteTap: () {
              widget.onToggleFavorite(product.id);
              setState(() {});
            },
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailsScreen(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}