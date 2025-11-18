import 'package:flutter/material.dart';
import 'package:kuker_bigaby_sweety/controllers/shopController.dart';
import 'detailProduk.dart';

class ProductListPage extends StatelessWidget {
  ProductListPage({super.key});

  final controller = Shopcontroller();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Menu')),
      body: ListView.builder(
        itemCount: controller.produkProduk.length,
        itemBuilder: (context, i) {
          final p = controller.produkProduk[i];

          return ListTile(
            leading: Image.asset(
              p.image,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
            title: Text(p.namaProduk),
            subtitle: Text('Rp ${p.harga.toStringAsFixed(0)}'),
            onTap: () {
              Navigator.pushNamed(
                context,
                ProductDetailPage.routeName,
                arguments: p,
              );
            },
          );
        },
      ),
    );
  }
}
