import 'package:flutter/material.dart';

class Product {
  final String id;
  final String imageAsset;
  final String title;
  final String price;
  bool isFavourite;
  bool isInCart;

  Product({
    required this.id,
    required this.imageAsset,
    required this.title,
    required this.price,
    this.isFavourite = false,
    this.isInCart = false,
  });
}