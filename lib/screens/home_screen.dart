import 'package:flutter/material.dart';

import 'complex/complex_screen_one.dart';
import 'complex/complex_screen_two.dart';
import 'notes/notes_screen.dart';
import 'simple/simple_screen_one.dart';
import 'simple/simple_screen_two.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Практическая работа'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Легкие макеты'),
              Tab(text: 'Сложные макеты'),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: TabBarView(
                children: [
                  _ScreenList(
                    items: [
                      _ScreenItemData(
                        title: 'medinow',
                        subtitle: 'Meditate With Us!',
                        icon: Icons.login_rounded,
                        onTap: () => _open(context, const SimpleScreenOne()),
                      ),
                      _ScreenItemData(
                        title: 'Mind Deep Relax',
                        subtitle: 'Meditation session with Peter Mach',
                        icon: Icons.spa_outlined,
                        onTap: () => _open(context, const SimpleScreenTwo()),
                      ),
                    ],
                  ),
                  _ScreenList(
                    items: [
                      _ScreenItemData(
                        title: 'My Weekly Tasks',
                        subtitle: 'Projects and tasks by Dan Smith',
                        icon: Icons.dashboard_outlined,
                        onTap: () => _open(context, const ComplexScreenOne()),
                      ),
                      _ScreenItemData(
                        title: 'Meditate',
                        subtitle: 'Meditation library and daily sessions',
                        icon: Icons.grid_view_rounded,
                        onTap: () => _open(context, const ComplexScreenTwo()),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: FilledButton.icon(
                onPressed: () => _open(context, const NotesScreen()),
                icon: const Icon(Icons.sticky_note_2_outlined),
                label: const Text(
                  'Практическая работа №2: Заметки',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScreenList extends StatelessWidget {
  const _ScreenList({required this.items});

  final List<_ScreenItemData> items;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(context).colorScheme.primary,
                child: Icon(item.icon),
              ),
              title: Text(
                item.title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(item.subtitle),
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: item.onTap,
            ),
          ),
        );
      },
    );
  }
}

class _ScreenItemData {
  const _ScreenItemData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
}
