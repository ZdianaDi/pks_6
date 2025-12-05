import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onFavoritePressed; 
  final VoidCallback onCartPressed; 

  const ProductCard({super.key, required this.product, required this.onFavoritePressed, required this.onCartPressed,});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cardWidth = (width - 48) / 2;
    final imageHeight = cardWidth;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: cardWidth,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.all(6),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              height: imageHeight - 12,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    product.imageAsset,
                    fit: BoxFit.cover,
                  ),

                  Positioned(
                    top: 8,
                    left: 8,
                    child: _OutlineIcon(
                      onTap: onFavoritePressed, 
                      icon: Icons.favorite_border,
                      color: product.isFavourite ? Colors.red : Colors.white,
                    ),
                  ),
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: _OutlineIcon(
                      onTap: onCartPressed,
                      icon: Icons.shopping_bag_outlined,
                      color: product.isInCart ? Colors.red : Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: cardWidth,
          child: Text(
            product.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              height: 1.22,
            ),
          ),
        ),

        const SizedBox(height: 8),

        Text(
          product.price,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

class _OutlineIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  const _OutlineIcon({required this.icon, required this.color, this.onTap,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, 
      child: Icon(icon, color: color, size: 20),
    );
  }
}
