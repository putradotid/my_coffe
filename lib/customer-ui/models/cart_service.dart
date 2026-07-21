// lib/models/cart_service.dart
import 'coffee_model.dart';

class CartService {
  static final List<CoffeeModel> _items = [];

  static List<CoffeeModel> get items => _items;

  static void addItem(CoffeeModel coffee) {
    _items.add(coffee);
  }

  static void removeItem(CoffeeModel coffee) {
    _items.remove(coffee);
  }

  static void clearCart() {
    _items.clear();
  }

  static double get total {
    return _items.fold(0.0, (sum, item) {
      final harga = double.tryParse(item.harga.replaceAll('.', '')) ?? 0.0;
      return sum + harga;
    });
  }
}
