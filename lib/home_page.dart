import 'package:flutter/material.dart';
import 'package:caffeine_tracker/models/brew_log_entry.dart';

class BrewLogHomePage extends StatefulWidget {
  const BrewLogHomePage({super.key});

  @override
  State<BrewLogHomePage> createState() => _BrewLogHomePageState();
}

class _BrewLogHomePageState extends State<BrewLogHomePage> {
  final List<BrewLogEntry> _entries = [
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

  final _textController = TextEditingController();

  void _showAddEntrySheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  labelText: 'Enter Coffee Name',
                ),
                autofocus: true,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_textController.text.isNotEmpty) {
                    setState(() {
                      _entries.insert(
                        0,
                        BrewLogEntry(
                          name: _textController.text,
                          icon: Icons.free_breakfast, // Default icon
                          timestamp: DateTime.now(),
                        ),
                      );
                    });
                    _textController.clear();
                    Navigator.pop(context); // Close the bottom sheet
                  }
                },
                child: const Text('Add'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BrewLog'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: _entries.length,
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          final entry = _entries[index];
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
        onPressed: _showAddEntrySheet,
        tooltip: 'Add Entry',
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}
