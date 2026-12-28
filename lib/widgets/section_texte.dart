import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  final String description;

  const SectionTexte({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        description,
        style: const TextStyle(height: 1.5, fontSize: 15),
      ),
    );
  }
}
