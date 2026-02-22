import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:caffeine_tracker/models/brew_log_entry.dart';

class BrewLogHomePage extends StatefulWidget {
  const BrewLogHomePage({super.key});

  @override
  State<BrewLogHomePage> createState() => _BrewLogHomePageState();
}

class _BrewLogHomePageState extends State<BrewLogHomePage> {
  final List<BrewLogEntry> _entries = [];
  static const _entriesKey = 'brew_log_entries';

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? entriesJson = prefs.getStringList(_entriesKey);
    if (entriesJson != null) {
      setState(() {
        _entries.clear();
        _entries.addAll(entriesJson
            .map((json) => BrewLogEntry.fromJson(jsonDecode(json))));
      });
    }
  }

  Future<void> _saveEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> entriesJson =
        _entries.map((entry) => jsonEncode(entry.toJson())).toList();
    await prefs.setStringList(_entriesKey, entriesJson);
  }

  final _textController = TextEditingController();

  void _showAddEntrySheet() {
    double currentCaffeineLevel = 3.0; // Initial value for the slider

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      labelText: 'Enter Coffee Name',
                    ),
                    autofocus: true,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Caffeine Level: ${currentCaffeineLevel.round()}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Slider(
                    value: currentCaffeineLevel,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: currentCaffeineLevel.round().toString(),
                    onChanged: (double value) {
                      setModalState(() {
                        currentCaffeineLevel = value;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_textController.text.isNotEmpty) {
                          setState(() {
                            _entries.insert(
                              0,
                              BrewLogEntry(
                                name: _textController.text,
                                icon: Icons.free_breakfast, // Default icon
                                timestamp: DateTime.now(),
                                caffeineLevel: currentCaffeineLevel.round(),
                              ),
                            );
                          });
                          _saveEntries();
                          _textController.clear();
                          Navigator.pop(context); // Close the bottom sheet
                        }
                      },
                      child: const Text('Add'),
                    ),
                  ),
                ],
              ),
            );
          },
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
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${entry.timestamp.hour}:${entry.timestamp.minute.toString().padLeft(2, '0')} - ${entry.timestamp.day}/${entry.timestamp.month}/${entry.timestamp.year}',
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: List.generate(
                      entry.caffeineLevel,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 2.0),
                        child: Image.asset(
                          'assets/images/coffee_bean.png',
                          width: 16,
                          height: 16,
                          color: Theme.of(context).cardColor,
                          colorBlendMode: BlendMode.multiply,
                        ),
                      ),
                    ),
                  ),
                ],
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
