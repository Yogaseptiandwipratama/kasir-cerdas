import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import 'product_provider.dart';

class RecommendationProvider with ChangeNotifier {
  final ProductProvider _productProvider;

  RecommendationProvider(this._productProvider);

  List<Product> getRecommendations(List<CartItem> cartItems) {
    if (cartItems.isEmpty) {
      // Default recommendations: popular items
      return _productProvider.products.take(4).toList();
    }

    // Get categories from cart
    Set<String> categories = cartItems.map((item) => item.product.category).toSet();

    // Recommend products from same categories not in cart
    List<Product> recommendations = [];
    for (String category in categories) {
      List<Product> categoryProducts = _productProvider.getProductsByCategory(category);
      for (Product product in categoryProducts) {
        if (!cartItems.any((item) => item.product.id == product.id)) {
          recommendations.add(product);
        }
      }
    }

    // If not enough, add from other categories
    if (recommendations.length < 4) {
      for (Product product in _productProvider.products) {
        if (!recommendations.contains(product) && !cartItems.any((item) => item.product.id == product.id)) {
          recommendations.add(product);
          if (recommendations.length >= 4) break;
        }
      }
    }

    return recommendations.take(4).toList();
  }
}