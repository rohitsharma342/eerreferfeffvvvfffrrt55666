import '../models/product_model.dart';
import '../models/review_model.dart';

class StaticData {
  static final List<ReviewModel> sampleReviews = [
    ReviewModel(
      id: 'r1',
      userName: 'John Doe',
      userAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
      rating: 4.5,
      comment: 'Great product! Exactly as described. Fast shipping too.',
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
    ReviewModel(
      id: 'r2',
      userName: 'Sarah Smith',
      userAvatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
      rating: 5.0,
      comment: 'Absolutely love it! Will definitely buy again.',
      date: DateTime.now().subtract(const Duration(days: 10)),
    ),
    ReviewModel(
      id: 'r3',
      userName: 'Mike Johnson',
      userAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
      rating: 4.0,
      comment: 'Good quality for the price. Recommended!',
      date: DateTime.now().subtract(const Duration(days: 15)),
    ),
  ];

  static final List<ProductModel> products = [
    ProductModel(
      id: 'p1',
      name: 'Wireless Bluetooth Headphones',
      description: 'Premium wireless headphones with active noise cancellation, 30-hour battery life, and premium sound quality. Features comfortable over-ear design with memory foam cushions. Compatible with all Bluetooth devices.',
      price: 149.99,
      originalPrice: 199.99,
      images: [
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=800',
        'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=800',
        'https://images.unsplash.com/photo-1487215078519-e21cc028cb29?w=800',
      ],
      category: 'Electronics',
      stock: 25,
      rating: 4.7,
      reviewCount: 128,
      reviews: sampleReviews,
      isTrending: true,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p2',
      name: 'Smart Watch Pro',
      description: 'Advanced smartwatch with health monitoring, GPS tracking, and 7-day battery life. Water-resistant up to 50m. Includes heart rate monitor, sleep tracker, and fitness features.',
      price: 299.99,
      originalPrice: 349.99,
      images: [
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800',
        'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=800',
      ],
      category: 'Electronics',
      stock: 15,
      rating: 4.8,
      reviewCount: 256,
      reviews: sampleReviews,
      isTrending: true,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p3',
      name: 'Minimalist Leather Wallet',
      description: 'Handcrafted genuine leather wallet with RFID blocking technology. Slim design with multiple card slots and cash compartment. Perfect for everyday use.',
      price: 49.99,
      originalPrice: 49.99,
      images: [
        'https://images.unsplash.com/photo-1627123424574-724758594e93?w=800',
        'https://images.unsplash.com/photo-1612902456551-333ac5afa26e?w=800',
      ],
      category: 'Fashion',
      stock: 50,
      rating: 4.5,
      reviewCount: 89,
      reviews: sampleReviews,
      isTrending: false,
      isOnSale: false,
    ),
    ProductModel(
      id: 'p4',
      name: 'Premium Running Shoes',
      description: 'Lightweight running shoes with responsive cushioning and breathable mesh upper. Designed for comfort during long-distance runs. Available in multiple colors.',
      price: 129.99,
      originalPrice: 159.99,
      images: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800',
        'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=800',
      ],
      category: 'Sports',
      stock: 30,
      rating: 4.6,
      reviewCount: 312,
      reviews: sampleReviews,
      isTrending: true,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p5',
      name: 'Organic Face Serum',
      description: 'Natural vitamin C serum with hyaluronic acid for glowing skin. Reduces dark spots and fine lines. Suitable for all skin types. Cruelty-free and vegan.',
      price: 34.99,
      originalPrice: 44.99,
      images: [
        'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=800',
        'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=800',
      ],
      category: 'Beauty',
      stock: 40,
      rating: 4.4,
      reviewCount: 178,
      reviews: sampleReviews,
      isTrending: false,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p6',
      name: 'Modern Table Lamp',
      description: 'Elegant LED table lamp with touch dimmer and USB charging port. Perfect for bedroom or office. Energy-efficient with warm white light.',
      price: 59.99,
      originalPrice: 79.99,
      images: [
        'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=800',
        'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=800',
      ],
      category: 'Home',
      stock: 20,
      rating: 4.3,
      reviewCount: 67,
      reviews: sampleReviews,
      isTrending: false,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p7',
      name: 'Portable Bluetooth Speaker',
      description: 'Waterproof portable speaker with 360-degree sound and 20-hour playtime. Perfect for outdoor adventures. Features built-in microphone for calls.',
      price: 79.99,
      originalPrice: 99.99,
      images: [
        'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=800',
        'https://images.unsplash.com/photo-1589003077984-894e133dabab?w=800',
      ],
      category: 'Electronics',
      stock: 35,
      rating: 4.5,
      reviewCount: 203,
      reviews: sampleReviews,
      isTrending: true,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p8',
      name: 'Classic Denim Jacket',
      description: 'Timeless denim jacket with modern fit. Made from premium cotton denim with brass buttons. Versatile piece for any wardrobe.',
      price: 89.99,
      originalPrice: 119.99,
      images: [
        'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=800',
        'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=800',
      ],
      category: 'Fashion',
      stock: 0,
      rating: 4.7,
      reviewCount: 145,
      reviews: sampleReviews,
      isTrending: false,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p9',
      name: 'Yoga Mat Premium',
      description: 'Eco-friendly yoga mat with non-slip surface and extra cushioning. Perfect for yoga, pilates, and floor exercises. Includes carrying strap.',
      price: 45.99,
      originalPrice: 55.99,
      images: [
        'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=800',
        'https://images.unsplash.com/photo-1599447421416-3414500d18a5?w=800',
      ],
      category: 'Sports',
      stock: 60,
      rating: 4.6,
      reviewCount: 234,
      reviews: sampleReviews,
      isTrending: false,
      isOnSale: true,
    ),
    ProductModel(
      id: 'p10',
      name: 'Aromatherapy Diffuser',
      description: 'Ultrasonic essential oil diffuser with color-changing LED lights. Whisper-quiet operation with auto shut-off. Creates a relaxing atmosphere.',
      price: 39.99,
      originalPrice: 49.99,
      images: [
        'https://images.unsplash.com/photo-1602928321679-560bb453f190?w=800',
        'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=800',
      ],
      category: 'Home',
      stock: 45,
      rating: 4.4,
      reviewCount: 156,
      reviews: sampleReviews,
      isTrending: true,
      isOnSale: true,
    ),
  ];

  static List<ProductModel> get trendingProducts => products.where((p) => p.isTrending).toList();
  
  static List<ProductModel> getProductsByCategory(String category) {
    if (category == 'All') return products;
    return products.where((p) => p.category == category).toList();
  }
  
  static List<ProductModel> searchProducts(String query) {
    final sanitizedQuery = query.trim().toLowerCase();
    if (sanitizedQuery.isEmpty) return products;
    return products.where((p) => 
      p.name.toLowerCase().contains(sanitizedQuery) ||
      p.description.toLowerCase().contains(sanitizedQuery) ||
      p.category.toLowerCase().contains(sanitizedQuery)
    ).toList();
  }
}