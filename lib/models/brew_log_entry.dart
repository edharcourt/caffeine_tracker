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

  factory BrewLogEntry.fromJson(Map<String, dynamic> json) {
    return BrewLogEntry(
      name: json['name'],
      icon: IconData(
        json['iconCodePoint'],
        fontFamily: json['iconFontFamily'],
      ),
      timestamp: DateTime.parse(json['timestamp']),
      caffeineLevel: json['caffeineLevel'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'iconCodePoint': icon.codePoint,
      'iconFontFamily': icon.fontFamily,
      'timestamp': timestamp.toIso8601String(),
      'caffeineLevel': caffeineLevel,
    };
  }
}
