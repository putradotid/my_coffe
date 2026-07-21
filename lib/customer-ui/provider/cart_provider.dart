// lib/providers/cart_provider.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:coffe_shop/customer-ui/pages/home_screen.dart';

// Kelas CartItem tidak ada perubahan
class CartItem {
  final CoffeeModel coffee;
  int quantity;

  CartItem({required this.coffee, this.quantity = 1});

  double get subTotal => (double.tryParse(coffee.harga) ?? 0.0) * quantity;
}

class CartProvider with ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  int get itemCount => _items.length;

  double get totalPrice {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.subTotal;
    });
    return total;
  }

  // Fungsi manajemen keranjang (addToCart, addQuantity, dll) tidak ada perubahan
  void addToCart(CoffeeModel coffee) {
    if (_items.containsKey(coffee.id)) {
      _items.update(coffee.id, (existingCartItem) {
        existingCartItem.quantity++;
        return existingCartItem;
      });
    } else {
      _items.putIfAbsent(
        coffee.id,
        () => CartItem(coffee: coffee, quantity: 1),
      );
    }
    notifyListeners();
  }

  void addQuantity(int coffeeId) {
    if (_items.containsKey(coffeeId)) {
      _items.update(coffeeId, (existingItem) {
        existingItem.quantity++;
        return existingItem;
      });
      notifyListeners();
    }
  }

  void removeQuantity(int coffeeId) {
    if (!_items.containsKey(coffeeId)) return;

    if (_items[coffeeId]!.quantity > 1) {
      _items.update(coffeeId, (existingItem) {
        existingItem.quantity--;
        return existingItem;
      });
    } else {
      _items.remove(coffeeId);
    }
    notifyListeners();
  }

  void clearItem(int coffeeId) {
    _items.remove(coffeeId);
    notifyListeners();
  }

  Future<bool> placeOrder() async {
    final url = Uri.parse(
      'https://4cf8-160-19-86-137.ngrok-free.app/api/pesanan',
    );

    try {
      final List<Map<String, dynamic>> detailPesananPayload =
          _items.values.map((cartItem) {
            return {
              'id_kopi': cartItem.coffee.id,
              'jumlah': cartItem.quantity,
              'harga_satuan': double.tryParse(cartItem.coffee.harga) ?? 0.0,
            };
          }).toList();

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'id_user': 1,
          'total_harga': totalPrice,
          'metode_pembayaran': 'Cash/Wallet',
          'detail_pesanan': detailPesananPayload,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        _items.clear();
        notifyListeners();
        return true;
      } else {
        print('Gagal mengirim pesanan. Status: ${response.statusCode}');
        print('Body: ${response.body}');
        return false;
      }
    } catch (error) {
      print('Terjadi error saat mengirim pesanan: $error');
      return false;
    }
  }
}
