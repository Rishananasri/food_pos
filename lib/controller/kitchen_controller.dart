import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:test/model/kitchen_model.dart';

class KitchenProvider extends ChangeNotifier {
  List<KitchenNote> kitchenOrders = [];

  final Box kitchenBox = Hive.box('kitchenBox');

  KitchenProvider() {
    loadOrders();
  }

  void loadOrders() {
    final data = kitchenBox.get('orders', defaultValue: []);
    kitchenOrders = (data as List)
        .map((e) => KitchenNote.fromMap(Map<String, dynamic>.from(e)))
        .toList();
    notifyListeners();
  }

  void saveOrders() {
    final data = kitchenOrders.map((e) => e.toMap()).toList();
    kitchenBox.put('orders', data);
  }

  void addKitchenOrder(KitchenNote order) {
    kitchenOrders.add(order);
    saveOrders();
    notifyListeners();
  }

  void updateStatus(int index, String status) {
    kitchenOrders[index].status = status;
    saveOrders();
    notifyListeners();
  }

  void deleteOrder(int index) {
    kitchenOrders.removeAt(index); // <- this works
    saveOrders();
    notifyListeners(); // <- forces UI to rebuild
  }

  void clearOrders() {
    kitchenOrders.clear();
    saveOrders();
    notifyListeners();
  }
}