import 'package:flutter/material.dart';

/// Model representing a book genre category.
class Genre {
  final String name;
  final IconData? icon;

  const Genre({
    required this.name,
    this.icon,
  });
}
