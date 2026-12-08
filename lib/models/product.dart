import 'package:flutter/material.dart';

/// Formats 1499 as "₹1,499".
String formatINR(int value) {
  final s = value.toString();
  if (s.length <= 3) return '₹$s';
  return '₹${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.image,
    required this.description,
    this.sizes = const [],
    this.colors = const [],
    this.rating = 4.8,
    this.reviews = 2500,
  });

  final String id;
  final String name;
  final String category; // Women, Men, Kids, Accessories
  final int price;
  final int? oldPrice;
  final String image;
  final String description;
  final List<String> sizes;
  final List<Color> colors;
  final double rating;
  final int reviews;

  int get discountPercent =>
      oldPrice == null ? 0 : ((oldPrice! - price) * 100 / oldPrice!).round();

  /// Related gallery photography for the product details page.
  List<String> get gallery {
    final related = switch (category) {
      'Women' => ['assets/images/top_women.jpg', 'assets/images/summer_dress.jpg'],
      'Men' => ['assets/images/tshirt_men.jpg', 'assets/images/denim_jacket.jpg'],
      'Kids' => ['assets/images/tshirt_kids.jpg', 'assets/images/frock_girls.jpg'],
      _ => ['assets/images/handbag.jpg', 'assets/images/hero.jpg'],
    };
    return [image, ...related.where((item) => item != image).take(2)];
  }

  static final List<Product> samples = [
    Product(
      id: '1',
      name: 'Floral Printed Dress',
      category: 'Women',
      price: 1499,
      oldPrice: 1999,
      image: 'assets/images/dress_floral.jpg',
      description:
          'A beautiful floral printed dress perfect for casual and festive occasions. Made with premium fabric for all-day comfort.',
      sizes: const ['S', 'M', 'L', 'XL'],
      colors: const [Color(0xFF7D2B3B), Color(0xFFF4C7C3), Color(0xFF5E6B4F)],
    ),
    Product(
      id: '2',
      name: 'Solid Shirt for Men',
      category: 'Men',
      price: 999,
      oldPrice: 1299,
      image: 'assets/images/shirt_men.jpg',
      description: 'A breathable solid shirt that works for office and weekends.',
      sizes: const ['S', 'M', 'L', 'XL', 'XXL'],
      colors: const [Color(0xFF1E1E1E), Color(0xFFD9BBA5)],
    ),
    Product(
      id: '3',
      name: 'Girls Frock Dress',
      category: 'Kids',
      price: 1299,
      oldPrice: 1899,
      image: 'assets/images/frock_girls.jpg',
      description: 'Soft, playful frock dress made for everyday fun.',
      sizes: const ['S', 'M', 'L'],
      colors: const [Color(0xFFF4C7C3), Color(0xFF7D2B3B)],
    ),
    Product(
      id: '4',
      name: "Casual Men's T-Shirt",
      category: 'Men',
      price: 799,
      oldPrice: 999,
      image: 'assets/images/tshirt_men.jpg',
      description: 'Everyday cotton t-shirt with a relaxed fit.',
      sizes: const ['S', 'M', 'L', 'XL'],
      colors: const [Color(0xFFD9BBA5), Color(0xFF1E1E1E)],
    ),
    Product(
      id: '5',
      name: "Women's Top",
      category: 'Women',
      price: 899,
      oldPrice: 1199,
      image: 'assets/images/top_women.jpg',
      description: 'Light, versatile top that pairs with everything.',
      sizes: const ['S', 'M', 'L'],
      colors: const [Color(0xFF1E1E1E), Color(0xFFF4C7C3)],
    ),
    Product(
      id: '6',
      name: 'Kids T-Shirt',
      category: 'Kids',
      price: 599,
      oldPrice: 799,
      image: 'assets/images/tshirt_kids.jpg',
      description: 'Comfortable kids tee in easy-care cotton.',
      sizes: const ['S', 'M', 'L'],
      colors: const [Color(0xFF5E6B4F), Color(0xFFD9BBA5)],
    ),
    Product(
      id: '7',
      name: 'Stylish Kurti',
      category: 'Women',
      price: 1199,
      oldPrice: 1599,
      image: 'assets/images/kurti.jpg',
      description: 'Elegant kurti with a soft drape for festive and daily wear.',
      sizes: const ['S', 'M', 'L', 'XL'],
      colors: const [Color(0xFF5E6B4F), Color(0xFF7D2B3B)],
    ),
    Product(
      id: '8',
      name: 'Denim Jacket',
      category: 'Men',
      price: 1799,
      oldPrice: 2299,
      image: 'assets/images/denim_jacket.jpg',
      description: 'Classic denim jacket that layers over any outfit.',
      sizes: const ['M', 'L', 'XL', 'XXL'],
      colors: const [Color(0xFF3D5A80)],
    ),
    Product(
      id: '9',
      name: 'Summer Dress',
      category: 'Women',
      price: 1299,
      oldPrice: 1899,
      image: 'assets/images/summer_dress.jpg',
      description: 'Breezy summer dress in a lightweight fabric.',
      sizes: const ['S', 'M', 'L'],
      colors: const [Color(0xFFF4C7C3), Color(0xFFD9BBA5)],
    ),
    Product(
      id: '10',
      name: 'Leather Handbag',
      category: 'Accessories',
      price: 2199,
      oldPrice: 2999,
      image: 'assets/images/handbag.jpg',
      description: 'Structured handbag with a roomy interior.',
      colors: const [Color(0xFFD9BBA5), Color(0xFF1E1E1E)],
    ),
  ];
}
