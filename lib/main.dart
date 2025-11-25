import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/recommendation_provider.dart';
import 'providers/navigation_provider.dart';
import 'screens/main_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/recommendation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (ctx) => ProductProvider()),
        ChangeNotifierProvider(create: (ctx) => CartProvider()),
        ChangeNotifierProvider(create: (ctx) => NavigationProvider()),
        ChangeNotifierProxyProvider<ProductProvider, RecommendationProvider>(
          create: (ctx) => RecommendationProvider(Provider.of<ProductProvider>(ctx, listen: false)),
          update: (ctx, productProvider, previous) => RecommendationProvider(productProvider),
        ),
      ],
      child: MaterialApp(
        title: 'Kasir Cerdas - Demon Slayer',
        theme: ThemeData(
          primarySwatch: Colors.red, // Demon Slayer red
          colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.red,
            accentColor: Colors.orange, // Accent for fire theme
          ),
          fontFamily: 'Roboto', // Or add custom font if available
        ),
        home: const MainScreen(),
        routes: {
          '/cart': (ctx) => const CartScreen(),
          '/checkout': (ctx) => const CheckoutScreen(),
          '/recommendations': (ctx) => const RecommendationScreen(),
        },
      ),
    );
  }
}
