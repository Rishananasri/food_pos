import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test/controller/cart_controller.dart';
import 'package:test/controller/food_controller.dart';
import 'package:test/controller/kitchen_controller.dart';
import 'package:test/model/food_item_model.dart';
import 'package:test/model/kitchen_model.dart';

class FoodDetailPopup extends StatelessWidget {
  final FoodItem item;

  const FoodDetailPopup({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FoodProvider(item: item),
      child: Consumer<FoodProvider>(
        builder: (context, provider, _) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: SizedBox(
              height: 700,
              child: Column(
                children: [
                   ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: Stack(
                      children: [
                        Image.asset(
                          item.image,
                          height: 250,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        Container(
                          height: 250,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, Colors.black26],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Icon(Icons.close, color: Colors.black),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                   Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: provider.decrement,
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                color: Colors.orange,
                                size: 30,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: Text(
                                provider.count.toString(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: provider.increment,
                              icon: const Icon(
                                Icons.add_circle_outline,
                                color: Colors.orange,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "AED ${provider.totalPrice.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                   Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Text(
                            item.name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),

                           if (item.variantPrices.isNotEmpty) ...[
                            const Text(
                              "Select Variant",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: item.variantPrices.keys.map((variant) {
                                bool selected = provider.variant == variant;
                                return ChoiceChip(
                                  label: Text(
                                    "$variant (+AED ${item.variantPrices[variant]})",
                                  ),
                                  selected: selected,
                                  selectedColor: Colors.orange,
                                  onSelected: (_) {
                                    provider.setVariant(variant);
                                  },
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 15),
                          ],

                           Row(
                            children: [
                              const Icon(
                                Icons.local_fire_department,
                                color: Colors.red,
                              ),
                              const SizedBox(width: 6),
                              const Text("Make it Spicy (+AED 2)"),
                              const Spacer(),
                              Switch(
                                value: provider.spicy,
                                onChanged: provider.setSpicy,
                                activeColor: Colors.orange,
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),

                           if (item.addOns.isNotEmpty) ...[
                            const Text(
                              "Add-ons",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 100,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: item.addOns.length,
                                itemBuilder: (context, index) {
                                  final addon = item.addOns[index];
                                  return GestureDetector(
                                    onTap: () => provider.toggleAddOn(index),
                                    child: Container(
                                      width: 90,
                                      margin: const EdgeInsets.only(right: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: addon.selected
                                              ? Colors.orange
                                              : Colors.grey.shade300,
                                        ),
                                      ),
                                      padding: const EdgeInsets.all(6),
                                      child: Column(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Image.asset(
                                              addon.image,
                                              height: 45,
                                              width: 45,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            addon.name,
                                            style: const TextStyle(
                                              fontSize: 11,
                                            ),
                                          ),
                                          Text(
                                            "+AED ${addon.price}",
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.orange,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],

                            if (item.comboItems.isNotEmpty) ...[
                            const Text(
                              "Combo Offers",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 120,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: item.comboItems.length,
                                itemBuilder: (context, index) {
                                  final combo = item.comboItems[index];
                                  return GestureDetector(
                                    onTap: () => provider.toggleCombo(index),
                                    child: Container(
                                      width: 100,
                                      margin: const EdgeInsets.only(right: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: combo.selected
                                              ? Colors.orange
                                              : Colors.grey.shade300,
                                        ),
                                      ),
                                      padding: const EdgeInsets.all(6),
                                      child: Column(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Image.asset(
                                              combo.image,
                                              height: 60,
                                              width: 60,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            combo.name,
                                            style: const TextStyle(
                                              fontSize: 11,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          Text(
                                            "AED ${combo.price}",
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Colors.orange,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],

                           const Text(
                            "Kitchen Note",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: provider.noteController,
                            maxLines: 2,
                            decoration: InputDecoration(
                              hintText: "Example: Less salt, extra cheese...",
                              prefixIcon: const Icon(Icons.restaurant_menu),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                   Padding(
                    padding: const EdgeInsets.all(14),
                    child: SizedBox(
                      width: double.infinity,
                      child: 
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          final cartProvider = context.read<CartProvider>();
                          final kitchenProvider = context
                              .read<KitchenProvider>();

                           cartProvider.addToCart(
                            item,
                            note: provider.noteController.text,
                            spicy: provider.spicy,
                            quantity: provider.count,
                            selectedAddOns: item.addOns
                                .where((a) => a.selected)
                                .map((a) => a.name)
                                .toList(),
                            selectedCombos: item.comboItems
                                .where((c) => c.selected)
                                .map((c) => c.name)
                                .toList(),
                          );

                           kitchenProvider.addKitchenOrder(
                            KitchenNote(
                              name: item.name,
                              image: item.image,
                              quantity: provider.count,
                              note: provider.noteController.text,
                            ),
                          );

                          Navigator.pop(context);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "${item.name} x${provider.count} added to cart & kitchen",
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          "Add to Cart",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
