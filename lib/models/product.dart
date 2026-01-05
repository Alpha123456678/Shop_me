import 'package:flutter/widgets.dart';

class Product with ChangeNotifier{
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final bool isFavorite;
  final String brand;
  final String productCategoryName;
  final bool isPopular;
  final int quantity;


  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.quantity,
    required this.brand,
    required this.productCategoryName,
    this.isFavorite = false,
    this.isPopular = false,
  });
}