import 'package:flutter/material.dart';

import '../../widgets/meditation_artwork.dart';

class ComplexScreenTwo extends StatefulWidget {
  const ComplexScreenTwo({super.key});

  @override
  State<ComplexScreenTwo> createState() => _ComplexScreenTwoState();
}

class _ComplexScreenTwoState extends State<ComplexScreenTwo> {
  static const _categories = [
    'All',
    'Bible in Year',
    'Dailies',
    'Minutes',
    'Novel',
  ];

  static const _meditations = [
    _Meditation(
      'The Sleep Hour',
      'Ashna Mukherjee',
      '3 Sessions',
      MeditationArt.sleep,
    ),
    _Meditation(
      'Easy on the Mission',
      'Peter Mach',
      '5 minutes',
      MeditationArt.moon,
    ),
    _Meditation(
      'Relax with Me',
      'Amanda James',
      '7 Sessions',
      MeditationArt.sun,
    ),
    _Meditation(
      'Sun and Energy',
      'Michael Hu',
      '5 minutes',
      MeditationArt.energy,
    ),
  ];

  int _selectedCategory = 0;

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
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 34,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final selected = index == _selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 7),
                          child: ChoiceChip(
                            label: Text(_categories[index]),
                            selected: selected,
                            showCheckmark: false,
                            labelStyle: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF687078),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 3,
                              vertical: 0,
                            ),
                            backgroundColor: const Color(0xFFF2F4F4),
                            selectedColor: const Color(0xFF0BA4A1),
                            side: BorderSide.none,
                            onSelected: (_) {
                              setState(() => _selectedCategory = index);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  _FeaturedMeditation(
                    onTap: () => _showMessage(context, 'A Song of Moon'),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    itemCount: _meditations.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.94,
                    ),
                    itemBuilder: (context, index) {
                      final meditation = _meditations[index];
                      return _MeditationCard(
                        meditation: meditation,
                        onTap: () => _showMessage(context, meditation.title),
                      );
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

class _FeaturedMeditation extends StatelessWidget {
  const _FeaturedMeditation({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 1.8,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: const MeditationArtwork(art: MeditationArt.moonSong),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'A Song of Moon',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          'Start with the basics',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: const Color(0xFF777B82),
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(
              Icons.favorite_border_rounded,
              size: 14,
              color: Color(0xFF777B82),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                '9 Sessions',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: const Color(0xFF777B82),
                    ),
              ),
            ),
            TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                minimumSize: const Size(40, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Start ›',
                style: TextStyle(
                  color: Color(0xFF74777E),
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MeditationCard extends StatelessWidget {
  const _MeditationCard({
    required this.meditation,
    required this.onTap,
  });

  final _Meditation meditation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: double.infinity,
                child: MeditationArtwork(art: meditation.art),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            meditation.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            meditation.artist,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFF858A94),
                  fontSize: 9,
                ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.favorite_border_rounded,
                size: 12,
                color: Color(0xFF777B82),
              ),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  meditation.length,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: const Color(0xFF777B82),
                        fontSize: 9,
                      ),
                ),
              ),
              const SizedBox(width: 3),
              const Icon(
                Icons.chevron_right_rounded,
                size: 15,
                color: Color(0xFF777B82),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Meditation {
  const _Meditation(
    this.title,
    this.artist,
    this.length,
    this.art,
  );

  final String title;
  final String artist;
  final String length;
  final MeditationArt art;
}
