import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/recommendation_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/navigation_provider.dart';
import '../widgets/product_item.dart';

class RecommendationScreen extends StatelessWidget {
  const RecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recommendationProvider = Provider.of<RecommendationProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);

    final recommendations = recommendationProvider.getRecommendations(cartProvider.items);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Recommendations'),
        actions: [
          Consumer<CartProvider>(
            builder: (ctx, cart, child) => IconButton(
              icon: Stack(
                children: [
                  const Icon(Icons.shopping_cart),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.red,
                        child: Text(
                          '${cart.itemCount}',
                          style: const TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
              onPressed: () {
                Provider.of<NavigationProvider>(context, listen: false).setIndex(2);
              },
            ),
          ),
        ],
      ),
      body: recommendations.isEmpty
          ? const Center(child: Text('No recommendations available'))
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: recommendations.length,
              itemBuilder: (ctx, i) => ProductItem(product: recommendations[i]),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3 / 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
            ),
    );
  }
}