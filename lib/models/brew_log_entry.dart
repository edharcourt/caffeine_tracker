class BrewLogEntry {
  final String name;
  final String imageAsset;
  final DateTime timestamp;
  final int caffeineLevel;

  const BrewLogEntry({
    required this.name,
    required this.imageAsset,
    required this.timestamp,
    required this.caffeineLevel,
  });

  factory BrewLogEntry.fromJson(Map<String, dynamic> json) {
    return BrewLogEntry(
      name: json['name'],
      imageAsset: json['imageAsset'],
      timestamp: DateTime.parse(json['timestamp']),
      caffeineLevel: json['caffeineLevel'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'imageAsset': imageAsset,
      'timestamp': timestamp.toIso8601String(),
      'caffeineLevel': caffeineLevel,
    };
  }
}
