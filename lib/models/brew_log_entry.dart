import 'package:flutter/material.dart';

class BrewLogEntry {
  final String name;
  final IconData icon;
  final DateTime timestamp;
  final int caffeineLevel;

  const BrewLogEntry({
    required this.name,
    required this.icon,
    required this.timestamp,
    required this.caffeineLevel,
  });
}
