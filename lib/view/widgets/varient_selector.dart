import 'package:flutter/material.dart';

class VariantSelector extends StatelessWidget {
  final String currentVariant;
  final bool spicy;
  final Map<String, double> variantPrices;
  final Function(String) onVariantSelected;
  final Function(bool) onSpicySelected;

  const VariantSelector({
    super.key,
    required this.currentVariant,
    required this.spicy,
    required this.variantPrices,
    required this.onVariantSelected,
    required this.onSpicySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          "Select Preferred Variant",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Column(
          children: variantPrices.entries.map((entry) {

            bool selected = currentVariant == entry.key;

            return GestureDetector(
              onTap: () => onVariantSelected(entry.key),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.orange.withOpacity(.1)
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selected
                        ? Colors.orange
                        : Colors.grey.shade300,
                  ),
                ),
                child: Row(
                  children: [

                    Text(
                      entry.key,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const Spacer(),

                    Text("+AED ${entry.value}"),

                    const SizedBox(width: 8),

                    if (selected)
                      const Icon(
                        Icons.check_circle,
                        color: Colors.orange,
                      )
                  ],
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 10),

        Row(
          children: [

            const Icon(
              Icons.local_fire_department,
              color: Colors.red,
            ),

            const SizedBox(width: 6),

            const Text("Make it Spicy"),

            const Spacer(),

            const Text("+AED 2"),

            Switch(
              value: spicy,
              activeColor: Colors.orange,
              onChanged: onSpicySelected,
            )
          ],
        )
      ],
    );
  }
}
