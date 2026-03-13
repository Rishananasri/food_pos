import 'package:flutter/material.dart';

class QuantitySelector extends StatelessWidget {
  final int count;
  final double totalPrice;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  const QuantitySelector(
      {super.key,
      required this.count,
      required this.totalPrice,
      required this.onIncrement,
      required this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: onDecrement),
        Text('$count', style: const TextStyle(fontSize: 18)),
        IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: onIncrement),
        const SizedBox(width: 20),
        Text('AED ${totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}