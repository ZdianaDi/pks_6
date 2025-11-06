import 'package:flutter/material.dart';

class BackgroundDecoration extends StatelessWidget {
  final double top;
  final double right;
  final String image;

  const BackgroundDecoration({super.key, required this.image, this.right = 0, this.top = 0});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      right: top,
      child: Image.asset(
        image,
        width: 400,
        height: 400,
        fit: BoxFit.cover, // Или BoxFit.contain
      ),
    );
  }
}