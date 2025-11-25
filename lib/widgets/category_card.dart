import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final Function() onTap;

  const CategoryCard({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blueGrey.shade50,
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Image.network(category.thumb, width: 60),
        title: Text(category.name,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
        subtitle: Text(
          category.description.length > 60
              ? "${category.description.substring(0, 60)}..."
              : category.description,
        ),
        onTap: onTap,
      ),
    );
  }
}
