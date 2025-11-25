import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Tanjiro\'s Nichirin Sword',
      price: 150000,
      category: 'Weapons',
      imageUrl: 'https://example.com/tanjiro_sword.jpg', // Placeholder
      description: 'The legendary sword used by Tanjiro Kamado.',
    ),
    Product(
      id: '2',
      name: 'Nezuko\'s Bamboo Muzzle',
      price: 50000,
      category: 'Accessories',
      imageUrl: 'https://example.com/nezuko_muzzle.jpg',
      description: 'Bamboo muzzle to keep Nezuko safe.',
    ),
    Product(
      id: '3',
      name: 'Zenitsu\'s Thunder Breathing Manual',
      price: 75000,
      category: 'Books',
      imageUrl: 'https://example.com/zenitsu_manual.jpg',
      description: 'Learn the art of Thunder Breathing.',
    ),
    Product(
      id: '4',
      name: 'Inosuke\'s Boar Head Mask',
      price: 100000,
      category: 'Accessories',
      imageUrl: 'https://example.com/inosuke_mask.jpg',
      description: 'Authentic boar head mask replica.',
    ),
    Product(
      id: '5',
      name: 'Kanao\'s Butterfly Hairpin',
      price: 25000,
      category: 'Accessories',
      imageUrl: 'https://example.com/kanao_hairpin.jpg',
      description: 'Elegant butterfly hairpin.',
    ),
    Product(
      id: '6',
      name: 'Demon Slayer Uniform',
      price: 200000,
      category: 'Clothing',
      imageUrl: 'https://example.com/uniform.jpg',
      description: 'Official Demon Slayer uniform.',
    ),
    Product(
      id: '7',
      name: 'Wisteria Flower Tea',
      price: 30000,
      category: 'Food',
      imageUrl: 'https://example.com/wisteria_tea.jpg',
      description: 'Tea made from wisteria flowers.',
    ),
    Product(
      id: '8',
      name: 'Tamayo\'s Kimono',
      price: 300000,
      category: 'Clothing',
      imageUrl: 'https://example.com/tamayo_kimono.jpg',
      description: 'Beautiful kimono inspired by Tamayo.',
    ),
  ];

  List<Product> get products => [..._products];

  List<String> get categories {
    return _products.map((product) => product.category).toSet().toList();
  }

  List<Product> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }

  List<Product> searchProducts(String query) {
    if (query.isEmpty) return products;
    return _products.where((product) => product.name.toLowerCase().contains(query.toLowerCase())).toList();
  }

  Product findById(String id) {
    return _products.firstWhere((product) => product.id == id);
  }
}