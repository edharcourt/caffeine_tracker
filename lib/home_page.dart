import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
  static const _coffeeBeanAsset = 'assets/images/coffee_bean.png';
  static const _caffeineStructureAsset = 'assets/images/Caffeine_structure.svg';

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
    String selectedAsset = _coffeeBeanAsset; // Default selection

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
                      labelText: 'Enter Drink Name',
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
                  Text('Symbol', style: Theme.of(context).textTheme.titleMedium),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text('Coffee Cup'),
                          value: _coffeeBeanAsset,
                          groupValue: selectedAsset,
                          onChanged: (value) {
                            setModalState(() {
                              selectedAsset = value!;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text('Caffeine'),
                          value: _caffeineStructureAsset,
                          groupValue: selectedAsset,
                          onChanged: (value) {
                            setModalState(() {
                              selectedAsset = value!;
                            });
                          },
                        ),
                      ),
                    ],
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
                                imageAsset: selectedAsset,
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

  Widget _buildLeadingImage(String imageAsset) {
    if (imageAsset == _coffeeBeanAsset) {
      return Icon(
        Icons.coffee,
        color: Theme.of(context).colorScheme.primary,
        size: 32,
      );
    } else if (imageAsset.endsWith('.svg')) {
      return SvgPicture.asset(
        imageAsset,
        width: 32,
        height: 32,
        colorFilter: ColorFilter.mode(
          Theme.of(context).colorScheme.primary,
          BlendMode.srcIn,
        ),
      );
    } else {
      return Image.asset(
        imageAsset,
        width: 32,
        height: 32,
      );
    }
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
              leading: _buildLeadingImage(entry.imageAsset),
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
                        child: entry.imageAsset == _coffeeBeanAsset
                            ? Icon(
                                Icons.coffee,
                                size: 16,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              )
                            : (entry.imageAsset.endsWith('.svg')
                                ? SvgPicture.asset(
                                    entry.imageAsset,
                                    width: 16,
                                    height: 16,
                                    colorFilter: ColorFilter.mode(
                                      Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                      BlendMode.srcIn,
                                    ),
                                  )
                                : Image.asset(
                                    entry.imageAsset,
                                    width: 16,
                                    height: 16,
                                  )),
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
