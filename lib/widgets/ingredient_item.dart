import 'package:flutter/material.dart';

class IngredientItem extends StatelessWidget {
  final String name;
  final String measure;

  const IngredientItem({super.key, required this.name, required this.measure});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text("• $name - $measure"),
    );
  }
}
