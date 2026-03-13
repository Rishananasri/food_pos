import 'package:test/model/food_item_model.dart';

class CartItem {
  final FoodItem item;
  int quantity;
  final String note;
  final bool spicy;
  final List<String> selectedAddOns;
  final List<String> selectedCombos;

  CartItem({
    required this.item,
    required this.quantity,
    this.note = '',
    this.spicy = false,
    this.selectedAddOns = const [],
    this.selectedCombos = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'name': item.name,
      'image': item.image,
      'price': item.price,
      'quantity': quantity,
      'note': note,
      'spicy': spicy,
      'selectedAddOns': selectedAddOns,
      'selectedCombos': selectedCombos,
    };
  }

  factory CartItem.fromMap(Map map) {
    return CartItem(
      item: FoodItem(
        name: map['name'],
        image: map['image'],
        price: map['price'],
        category: '',
        variantPrices: {},
        addOns: [],
        comboItems: [],
      ),
      quantity: map['quantity'],
      note: map['note'],
      spicy: map['spicy'],
      selectedAddOns: List<String>.from(map['selectedAddOns'] ?? []),
      selectedCombos: List<String>.from(map['selectedCombos'] ?? []),
    );
  }
}