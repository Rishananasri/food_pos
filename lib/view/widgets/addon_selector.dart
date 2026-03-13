import 'package:flutter/material.dart';

class AddOnsSelector extends StatelessWidget {
  final bool extraVeg;
  final bool extraCheese;
  final bool showCombo;
  final ValueChanged<bool> onExtraVegChanged;
  final ValueChanged<bool> onExtraCheeseChanged;
  final ValueChanged<bool> onShowComboChanged;

  const AddOnsSelector({
    super.key,
    required this.extraVeg,
    required this.extraCheese,
    required this.showCombo,
    required this.onExtraVegChanged,
    required this.onExtraCheeseChanged,
    required this.onShowComboChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckboxListTile(
          value: extraVeg,
          title: const Text('Extra Veg Patty (+AED 2)'),
          onChanged: (val) {
            if (val != null) onExtraVegChanged(val);
          },
        ),
        CheckboxListTile(
          value: extraCheese,
          title: const Text('Extra Cheese (+AED 1.5)'),
          onChanged: (val) {
            if (val != null) onExtraCheeseChanged(val);
          },
        ),
        CheckboxListTile(
          value: showCombo,
          title: const Text('Show Combo'),
          onChanged: (val) {
            if (val != null) onShowComboChanged(val);
          },
        ),
      ],
    );
  }
}
