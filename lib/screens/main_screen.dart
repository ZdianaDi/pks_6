import 'package:flutter/material.dart';
import '../models/product.dart';
import 'cart_screen.dart';
import 'favourites_screen.dart';
import 'shop_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Product> _products = [
    Product(
      id: '1',
      imageAsset: 'lib/assets/images/itemplaceholder.png',
      title: 'Lorem ipsum dolor sit amet consectetur',
      price: '\$37.00',
    ),
    Product(
      id: '2',
      imageAsset: 'lib/assets/images/itemplaceholder.png',
      title: 'Lorem ipsum dolor sit amet consectetur',
      price: '\$37.00',
      isFavourite: true,
    ),
    Product(
      id: '3',
      imageAsset: 'lib/assets/images/itemplaceholder.png',
      title: 'Lorem ipsum dolor sit amet consectetur',
      price: '\$37.00',
      isFavourite: true,
      isInCart: true,
    ),
    Product(
      id: '4',
      imageAsset: 'lib/assets/images/itemplaceholder.png',
      title: 'Lorem ipsum dolor sit amet consectetur',
      price: '\$37.00',
    ),
    Product(
      id: '5',
      imageAsset: 'lib/assets/images/itemplaceholder.png',
      title: 'Lorem ipsum dolor sit amet consectetur',
      price: '\$37.00',
      isInCart: true,
    ),
    Product(
      id: '6',
      imageAsset: 'lib/assets/images/itemplaceholder.png',
      title: 'Lorem ipsum dolor sit amet consectetur',
      price: '\$37.00',
    ),
    Product(
      id: '7',
      imageAsset: 'lib/assets/images/itemplaceholder.png',
      title: 'Lorem ipsum dolor sit amet consectetur',
      price: '\$37.00',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      ShopScreen(
         products: _products,
        onToggleFavorite: (productId) {
          setState(() {
            final index = _products.indexWhere((p) => p.id == productId);
            if (index != -1) {
              _products[index].isFavourite = !_products[index].isFavourite;
            }
          });
        },
        onToggleCart: (productId) {
          setState(() {
            final index = _products.indexWhere((p) => p.id == productId);
            if (index != -1) {
              _products[index].isInCart = !_products[index].isInCart;
            }
          });
        },
      ),
      FavouritesScreen(
        products: _products,
        onToggleFavorite: (productId) {
          setState(() {
            final index = _products.indexWhere((p) => p.id == productId);
            if (index != -1) {
              _products[index].isFavourite = !_products[index].isFavourite;
            }
          });
        },
        onToggleCart: (productId) {
          setState(() {
            final index = _products.indexWhere((p) => p.id == productId);
            if (index != -1) {
              _products[index].isInCart = !_products[index].isInCart;
            }
          });
        },
      ),
      CartScreen(products: _products),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavBarItem(
                  icon: Icons.home_outlined,
                  isActive: _currentIndex == 0,
                  onTap: () => setState(() => _currentIndex = 0),
                ),
                _NavBarItem(
                  icon: Icons.favorite_border,
                  isActive: _currentIndex == 1,
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                _NavBarItem(
                  icon: Icons.shopping_bag_outlined,
                  isActive: _currentIndex == 2,
                  onTap: () => setState(() => _currentIndex = 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        icon,
        color: isActive ? const Color(0xFF0066FF) : Colors.grey[400],
        size: 28,
      ),
    );
  }
}