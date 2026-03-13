import 'package:flutter/material.dart';

class KitchenNoteField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  const KitchenNoteField({
    super.key,
    required this.controller,
    this.hint = 'Example: Less salt, extra cheese...',
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: 3,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(Icons.restaurant_menu),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}