import 'package:flutter/material.dart';
import '../models/produk.dart';
import '../services/cartService.dart';

class ProductDetailPage extends StatelessWidget {
  static const routeName = '/product-detail';

  final ProdukModel product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = CartService();

    return Scaffold(
      appBar: AppBar(title: Text(product.namaProduk)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(product.image, width: double.infinity, height: 250, fit: BoxFit.cover),
            const SizedBox(height: 12),
            Text(product.namaProduk, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Rp ${product.harga.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 19, color: Colors.green)),
            const SizedBox(height: 12),

            Text(product.deskripsiPanjang),
            const SizedBox(height: 12),

            const Text("Detail Produk", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("Berat bersih: ${product.beratBersih}"),
            Text("Kadaluarsa: ${product.tanggalKadaluarsa}"),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  cart.create(product);
                  Navigator.pushNamed(context, '/cart');
                },
                child: const Text("Add to Cart"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
