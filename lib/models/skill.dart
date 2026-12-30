import 'package:flutter/material.dart';

class Skill {
  const Skill({
    required this.id,
    required this.name,
    required this.category,
    required this.level,
    required this.description,
    required this.icon,
    this.isInitiallyFavorite = false,
  });

  final String id;
  final String name;
  final String category;
  final String level;
  final String description;
  final IconData icon;
  final bool isInitiallyFavorite;
}
