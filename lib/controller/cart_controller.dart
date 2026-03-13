import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:test/model/addon_item_model.dart';
import 'package:test/model/cart_model.dart';
import 'package:test/model/combo_item_model.dart';
import 'package:test/model/food_item_model.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> cartItems = [];
  final cartBox = Hive.box('foodBox');

  CartProvider() {
    loadCart();
  }

  void loadCart() {
    final data = cartBox.get('cart', defaultValue: []);
    cartItems = (data as List)
        .map((e) => CartItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
    notifyListeners();
  }

  void saveCart() {
    final data = cartItems.map((e) => e.toMap()).toList();
    cartBox.put('cart', data);
  }

  void addToCart(
  FoodItem item, {
  String note = '',
  bool spicy = false,
  int quantity = 1,
  List<String> selectedAddOns = const [],
  List<String> selectedCombos = const [],
}) {
  cartItems.add(
    CartItem(
      item: item,
      quantity: quantity,
      note: note,
      spicy: spicy,
      selectedAddOns: selectedAddOns,
      selectedCombos: selectedCombos,
    ),
  );

  saveCart();
  notifyListeners();
}

  void removeItem(int index) {
    cartItems.removeAt(index);
    saveCart();
    notifyListeners();
  }

  void clearCart() {
    cartItems.clear();
    saveCart();
    notifyListeners();
  }

  double itemTotal(CartItem item) {
    double total = item.item.price * item.quantity;

    for (var addonName in item.selectedAddOns) {
      final addon =
          item.item.addOns.firstWhere((a) => a.name == addonName, orElse: () => AddOnItem(name: '', image: '', price: 0));
      total += addon.price * item.quantity;
    }

    for (var comboName in item.selectedCombos) {
      final combo =
          item.item.comboItems.firstWhere((c) => c.name == comboName, orElse: () => ComboItem(name: '', image: '', price: 0));
      total += combo.price * item.quantity;
    }

    if (item.spicy) total += 2.0 * item.quantity;

    return total;
  }

  double cartTotal() {
    return cartItems.fold(0.0, (sum, item) => sum + itemTotal(item));
  }
}