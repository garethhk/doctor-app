import 'package:flutter/material.dart';

class Category {
  final String title;
  final int doctorsNumber;
  final IconData icon;

  const Category({
    required this.title,
    required this.doctorsNumber,
    required this.icon,
  });
}
