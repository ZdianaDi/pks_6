import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class FavouritesScreen extends StatelessWidget {
  final List<Product> products;
  final Function(String) onToggleFavorite;  
  final Function(String) onToggleCart;  

  const FavouritesScreen({super.key, required this.products, required this.onToggleFavorite, required this.onToggleCart});

  @override
  Widget build(BuildContext context) {
    final favouriteProducts = products.where((p) => p.isFavourite).toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Text(
                'Favourites',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 24,
                    childAspectRatio: 0.65,
                  ),
                  itemCount: favouriteProducts.length,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      product: favouriteProducts[index],
                      onFavoritePressed: () {
                        onToggleFavorite(favouriteProducts[index].id);
                      },
                      onCartPressed: () {
                        onToggleCart(favouriteProducts[index].id);     
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}