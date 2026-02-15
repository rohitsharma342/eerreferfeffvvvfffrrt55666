import 'review_model.dart';

class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final List<String> images;
  final String category;
  final int stock;
  final double rating;
  final int reviewCount;
  final List<ReviewModel> reviews;
  final bool isTrending;
  final bool isOnSale;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.images,
    required this.category,
    required this.stock,
    required this.rating,
    required this.reviewCount,
    required this.reviews,
    this.isTrending = false,
    this.isOnSale = false,
  });

  bool get isInStock => stock > 0;
  double get discountPercentage => originalPrice > price ? ((originalPrice - price) / originalPrice * 100) : 0;
}