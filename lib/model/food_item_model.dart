import 'package:test/model/addon_item_model.dart';
import 'package:test/model/combo_item_model.dart';

class FoodItem {
  final String name;
  final String image;
  final String category;
  final double price;

  final Map<String, double> variantPrices;

  final List<AddOnItem> addOns;
  final List<ComboItem> comboItems;

  FoodItem({
    required this.name,
    required this.image,
    required this.category,
    required this.price,
    required this.variantPrices,
    required this.addOns,
    required this.comboItems,
  });
}