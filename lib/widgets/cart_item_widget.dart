import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem cartItem;

  const CartItemWidget({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(cartItem.product.imageUrl),
          ),
          title: Text(cartItem.product.name),
          subtitle: Text('Rp ${cartItem.product.price.toStringAsFixed(0)}'),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  if (cartItem.quantity > 1) {
                    cartProvider.updateQuantity(cartItem.product.id, cartItem.quantity - 1);
                  } else {
                    cartProvider.removeItem(cartItem.product.id);
                  }
                },
              ),
              Text('${cartItem.quantity}'),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  cartProvider.updateQuantity(cartItem.product.id, cartItem.quantity + 1);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}