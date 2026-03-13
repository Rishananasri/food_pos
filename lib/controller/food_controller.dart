import 'package:flutter/material.dart';
import 'package:test/model/food_item_model.dart';

class FoodProvider extends ChangeNotifier {
  final FoodItem item;

  FoodProvider({required this.item});

  int count = 1;
  String variant = "";
  bool spicy = false;
  double spicyPrice = 2.0;
  TextEditingController noteController = TextEditingController();

  void toggleAddOn(int index) {
    item.addOns[index].selected = !item.addOns[index].selected;
    notifyListeners();
  }

  void toggleCombo(int index) {
    item.comboItems[index].selected = !item.comboItems[index].selected;
    notifyListeners();
  }

  void increment() {
    count++;
    notifyListeners();
  }

  void decrement() {
    if (count > 1) {
      count--;
      notifyListeners();
    }
  }

  void setVariant(String value) {
    variant = value;
    notifyListeners();
  }

  void setSpicy(bool value) {
    spicy = value;
    notifyListeners();
  }

  double get totalPrice {
    double basePrice = item.variantPrices[variant] ?? item.price;

    double addonPrice = item.addOns.fold(
        0, (sum, addon) => sum + (addon.selected ? addon.price : 0));

    double comboPrice = item.comboItems.fold(
        0, (sum, combo) => sum + (combo.selected ? combo.price : 0));

    double spicyExtra = spicy ? spicyPrice : 0;

    return (basePrice + addonPrice + comboPrice + spicyExtra) * count;
  }
}