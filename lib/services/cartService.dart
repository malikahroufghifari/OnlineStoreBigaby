import 'package:flutter/foundation.dart';
import '../models/produk.dart';

class CartItem {
  final ProdukModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.harga * quantity;
}

class CartService extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  int get totalQuantity => _items.values.fold(0, (s, e) => s + e.quantity);
  double get totalPrice => _items.values.fold(0.0, (s, e) => s + e.total);

  void create(ProdukModel product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product);
    }
    notifyListeners();
  }

  void updateQuantity(String id, int qty) {
    if (_items.containsKey(id)) {
      if (qty <= 0) {
        _items.remove(id);
      } else {
        _items[id]!.quantity = qty;
      }
      notifyListeners();
    }
  }

  void delete(String id) {
    _items.remove(id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
