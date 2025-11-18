import 'package:flutter/material.dart';
import '../services/cartService.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartService cart = CartService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Keranjang kosong'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, i) {
                      final item = cart.items[i];
                      return Card(
                        child: ListTile(
                          leading: Image.asset(
                            item.product.image,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),

                          title: Text(item.product.namaProduk),

                          subtitle: Text(
                            'Rp ${item.product.harga.toStringAsFixed(0)}  ×  ${item.quantity}'
                            'Total: Rp ${item.total.toStringAsFixed(0)}',
                          ),

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  setState(() {
                                    cart.updateQuantity(
                                      item.product.id,
                                      item.quantity - 1,
                                    );
                                  });
                                },
                              ),
                              Text(item.quantity.toString()),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  setState(() {
                                    cart.updateQuantity(
                                      item.product.id,
                                      item.quantity + 1,
                                    );
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () {
                                  setState(() {
                                    cart.delete(item.product.id);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // TOTAL HARGA
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "Total: Rp ${cart.totalPrice.toStringAsFixed(0)}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                // BUTTON CHECKOUT
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Checkout"),
                        content: const Text("Pesanan berhasil dibuat."),
                        actions: [
                          TextButton(
                            onPressed: () {
                              setState(() {
                                cart.clear();
                              });
                              Navigator.pop(context);
                            },
                            child: const Text("OK"),
                          )
                        ],
                      ),
                    );
                  },
                  child: const Text("Checkout"),
                ),

                const SizedBox(height: 16),
              ],
            ),
    );
  }
}
