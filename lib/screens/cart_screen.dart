import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../screens/product_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          if (cartProvider.totalItems > 0)
            IconButton(
              onPressed: () {
                cartProvider.clearCart();
              },
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Clear Cart',
            ),
        ],
      ),

      body: cartProvider.totalItems == 0
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shopping_cart_outlined,
              size: 85,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            const Text(
              'Your cart is empty!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProductScreen(),
                  ),
                      (route) => false,
                );
              },
              child: const Text('Continue Shopping'),
            ),
          ],
        ),
      )

          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: cartProvider.cart.length,
              itemBuilder: (context, index) {
                final id = cartProvider.cart.keys.toList()[index];
                final product = cartProvider.getProduct(id);
                final quantity = cartProvider.cart[id]!;

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Text(
                          product.image,
                          style: const TextStyle(fontSize: 35),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '৳${product.price.toStringAsFixed(0)}',
                              ),
                              Text('Quantity: $quantity'),
                            ],
                          ),
                        ),

                        Column(
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    cartProvider.decreaseQuantity(id);
                                  },
                                  icon: const Icon(
                                    Icons.remove_circle_outline,
                                  ),
                                ),
                                Text('$quantity'),
                                IconButton(
                                  onPressed: () {
                                    cartProvider.increaseQuantity(id);
                                  },
                                  icon: const Icon(
                                    Icons.add_circle_outline,
                                  ),
                                ),
                              ],
                            ),

                            IconButton(
                              onPressed: () {
                                cartProvider.removeFromCart(id);
                              },
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Column(
              children: [
                _summaryRow(
                  'Total Items',
                  '${cartProvider.totalItems}',
                ),

                _summaryRow(
                  'Subtotal',
                  '৳${cartProvider.subtotal.toStringAsFixed(2)}',
                ),

                _summaryRow(
                  'Discount (10%)',
                  '- ৳${cartProvider.discount.toStringAsFixed(2)}',
                ),

                const Divider(),

                _summaryRow(
                  'Final Total',
                  '৳${cartProvider.finalTotal.toStringAsFixed(2)}',
                  isBold: true,
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      cartProvider.clearCart();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(14),
                    ),
                    child: const Text('Clear Cart'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
      String title,
      String value, {
        bool isBold = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 17 : 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 17 : 14,
            ),
          ),
        ],
      ),
    );
  }
}