import 'package:flutter/material.dart';

import '../../widgets/meditation_artwork.dart';

class SimpleScreenTwo extends StatelessWidget {
  const SimpleScreenTwo({super.key});

  static const _sessions = [
    _Session('Sweet Memories', 'December 29 · Pre-Launch', Color(0xFF3887E8)),
    _Session('A Day Dream', 'December 29 · Pre-Launch', Color(0xFF0BA6A4)),
    _Session('Mind Explore', 'December 29 · Pre-Launch', Color(0xFFEF9A36)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFEFE),
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Meditate'),
        actions: [
          IconButton(
            tooltip: 'Поиск',
            onPressed: () {},
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                    aspectRatio: 1.8,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: const MeditationArtwork(
                        art: MeditationArt.stairs,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Peter Mach',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: const Color(0xFF8F9298),
                        ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Mind Deep Relax',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Join the Community as we prepare over 33 days to relax and refresh the mind and happiness session across the World.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF74777E),
                          height: 1.35,
                        ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 42,
                    child: FilledButton.icon(
                      onPressed: () =>
                          _showMessage(context, 'Playing next session'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF079D9D),
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                      ),
                      icon: const Icon(Icons.play_arrow_rounded, size: 18),
                      label: const Text(
                        'Play Next Session',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ListView.builder(
                    itemCount: _sessions.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return _SessionTile(session: _sessions[index]);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({required this.session});

  final _Session session;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: session.color,
          borderRadius: BorderRadius.circular(9),
        ),
        child: const Icon(
          Icons.play_arrow_rounded,
          color: Colors.white,
          size: 22,
        ),
      ),
      title: Text(
        session.title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
      subtitle: Text(
        session.subtitle,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: const Color(0xFF93969B),
              fontSize: 9,
            ),
      ),
      trailing: const Icon(
        Icons.more_horiz_rounded,
        color: Color(0xFFB8BBC0),
      ),
      onTap: () {},
    );
  }
}

class _Session {
  const _Session(this.title, this.subtitle, this.color);

  final String title;
  final String subtitle;
  final Color color;
}
