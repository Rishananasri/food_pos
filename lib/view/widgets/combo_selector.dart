import 'package:flutter/material.dart';

class ComboSelector extends StatelessWidget {
  final List<Map<String, dynamic>> comboItems;
  const ComboSelector({super.key, required this.comboItems});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: comboItems.map((c) {
          return Container(
            width: 100,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            child: Column(
              children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(c['image'], height: 60, fit: BoxFit.cover)),
                const SizedBox(height: 5),
                Text('AED ${c['price'].toStringAsFixed(2)}'),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}