import 'package:flutter/material.dart';

class BrewLogEntry {
  final String name;
  final IconData icon;
  final DateTime timestamp;

  const BrewLogEntry({
    required this.name,
    required this.icon,
    required this.timestamp,
  });
}
