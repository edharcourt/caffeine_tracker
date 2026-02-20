import 'package:flutter/material.dart';

void main() {
  runApp(const BrewLogApp());
}

class BrewLogApp extends StatelessWidget {
  const BrewLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BrewLog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const BrewLogHomePage(),
    );
  }
}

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

class BrewLogHomePage extends StatelessWidget {
  const BrewLogHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<BrewLogEntry> entries = [
      BrewLogEntry(
        name: 'Espresso',
        icon: Icons.coffee,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      BrewLogEntry(
        name: 'Latte',
        icon: Icons.local_cafe,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      BrewLogEntry(
        name: 'Mocha',
        icon: Icons.coffee_maker,
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('BrewLog'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: entries.length,
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          final entry = entries[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Icon(
                entry.icon,
                color: Theme.of(context).colorScheme.primary,
                size: 32,
              ),
              title: Text(
                entry.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              subtitle: Text(
                '${entry.timestamp.hour}:${entry.timestamp.minute.toString().padLeft(2, '0')} - ${entry.timestamp.day}/${entry.timestamp.month}/${entry.timestamp.year}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Future: Navigate to details
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Future: Add new entry
        },
        tooltip: 'Add Entry',
        child: const Icon(Icons.add),
      ),
    );
  }
}
