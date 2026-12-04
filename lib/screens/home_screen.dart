import 'package:flutter/material.dart';

import '../core/di/service_locator.dart';
import '../data/repositories/ninjas_repository.dart';
import 'exercises_screen.dart';
import 'facts_screen.dart';
import 'notes/notes_screen.dart';
import 'quotes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NinjasRepository _repository = getIt<NinjasRepository>();
  int _selectedIndex = 0;

  Future<void> _showApiKeyDialog() async {
    final controller = TextEditingController(
      text: _repository.apiKey.isEmpty ? '' : _repository.apiKey,
    );
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('API-ключ'),
        content: TextField(
          controller: controller,
          autofocus: true,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Ключ api-ninjas.com',
            hintText: 'Вставьте свой API-ключ',
            prefixIcon: Icon(Icons.key_rounded),
          ),
          onChanged: _repository.updateApiKey,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Готово'),
          ),
        ],
      ),
    );
    controller.dispose();
  }

  void _openNotes() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const NotesScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const destinations = [
      NavigationDestination(
        icon: Icon(Icons.fitness_center_outlined),
        selectedIcon: Icon(Icons.fitness_center_rounded),
        label: 'Упражнения',
      ),
      NavigationDestination(
        icon: Icon(Icons.format_quote_rounded),
        label: 'Цитаты',
      ),
      NavigationDestination(
        icon: Icon(Icons.auto_awesome_outlined),
        selectedIcon: Icon(Icons.auto_awesome_rounded),
        label: 'Факты',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(destinations[_selectedIndex].label),
        actions: [
          IconButton(
            tooltip: 'Открыть заметки',
            onPressed: _openNotes,
            icon: const Icon(Icons.sticky_note_2_outlined),
          ),
          IconButton(
            tooltip: 'Настроить API-ключ',
            onPressed: _showApiKeyDialog,
            icon: const Icon(Icons.key_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          ExercisesScreen(),
          QuotesScreen(),
          FactsScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        destinations: destinations,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
