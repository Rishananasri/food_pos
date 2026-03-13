import 'package:test/model/addon_item_model.dart';
import 'package:test/model/combo_item_model.dart';
import 'package:test/model/food_item_model.dart';

final List<FoodItem> foodItems = [
  FoodItem(
    name: "Hotdog Burger",
    image: "assets/images/Hot Dog burger.jpeg",
    category: "Burger",
    price: 7,
    variantPrices: {"S": 7.0, "M": 9.0, "L": 11.0},
    addOns: [
      AddOnItem(name: "Cheese", price: 2, image: "assets/images/cheese.jpeg"),
      AddOnItem(name: "Fries", price: 3, image: "assets/images/Fries.jpeg"),
    ],
    comboItems: [
      ComboItem(
        name: "Fries + Coke",
        price: 2,
        image: "assets/images/combo.jpeg",
      ),
    ],
  ),

  FoodItem(
    name: "Chi. Nuggets Burger",
    image: "assets/images/Chi. Nuggets Burger.jpeg",
    category: "Burger",
    price: 10,
    variantPrices: {"S": 10.0, "M": 14.0, "L": 18.0},
    addOns: [
      AddOnItem(
        name: "Extra Cheese",
        price: 3,
        image: "assets/images/cheese.jpeg",
      ),
      AddOnItem(
        name: "extra chicken",
        price: 2,
        image: "assets/images/extrachicken.jpeg",
      ),
    ],
    comboItems: [
      ComboItem(name: "Pepsi", price: 2, image: "assets/images/PEPSI.jpeg"),
    ],
  ),
  FoodItem(
    name: "Mutton Burger",
    image: "assets/images/Mutton Burger.jpeg",
    category: "Burger",
    price: 10,
    variantPrices: {"S": 10.0, "M": 14.0, "L": 18.0},
    addOns: [
      AddOnItem(
        name: "Extra Cheese",
        price: 3,
        image: "assets/images/cheese.jpeg",
      ),
      AddOnItem(
        name: "extra chicken",
        price: 2,
        image: "assets/images/extrachicken.jpeg",
      ),
    ],
    comboItems: [
      ComboItem(name: "Pepsi", price: 2, image: "assets/images/PEPSI.jpeg"),
    ],
  ),
  FoodItem(
    name: "Zinger Burger",
    image: "assets/images/Chi. Nuggets Burger.jpeg",
    category: "Burger",
    price: 8,
    variantPrices: {"S": 10.0, "M": 14.0, "L": 18.0},
    addOns: [
      AddOnItem(
        name: "Extra Cheese",
        price: 3,
        image: "assets/images/cheese.jpeg",
      ),
      AddOnItem(
        name: "extra chicken",
        price: 2,
        image: "assets/images/extrachicken.jpeg",
      ),
    ],
    comboItems: [
      ComboItem(name: "Pepsi", price: 2, image: "assets/images/PEPSI.jpeg"),
    ],
  ),
  FoodItem(
    name: "Vegetable Burger",
    image: "assets/images/Vegetable Burger.jpeg",
    category: "Burger",
    price: 10,
    variantPrices: {"S": 10.0, "M": 14.0, "L": 18.0},
    addOns: [
      AddOnItem(
        name: "Extra Cheese",
        price: 3,
        image: "assets/images/cheese.jpeg",
      ),
      AddOnItem(
        name: "extra chicken",
        price: 2,
        image: "assets/images/extrachicken.jpeg",
      ),
    ],
    comboItems: [
      ComboItem(name: "Pepsi", price: 2, image: "assets/images/PEPSI.jpeg"),
    ],
  ),
  FoodItem(
    name: "Shawarma Burger",
    image: "assets/images/Shawarma Burger.jpeg",
    category: "Burger",
    price: 9,
    variantPrices: {"S": 10.0, "M": 14.0, "L": 18.0},
    addOns: [
      AddOnItem(
        name: "Extra Cheese",
        price: 3,
        image: "assets/images/cheese.jpeg",
      ),
      AddOnItem(
        name: "extra chicken",
        price: 2,
        image: "assets/images/extrachicken.jpeg",
      ),
    ],
    comboItems: [
      ComboItem(name: "Pepsi", price: 2, image: "assets/images/PEPSI.jpeg"),
    ],
  ),
];
