import 'package:flutter/material.dart';

import '../core/di/service_locator.dart';
import '../data/models/exercise.dart';
import '../data/repositories/ninjas_repository.dart';
import 'widgets/request_state_view.dart';

class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({super.key});

  @override
  State<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends State<ExercisesScreen> {
  final NinjasRepository _repository = getIt<NinjasRepository>();
  static const _muscles = [
    ('chest', 'Грудь'),
    ('biceps', 'Бицепс'),
    ('triceps', 'Трицепс'),
    ('abdominals', 'Пресс'),
    ('quadriceps', 'Ноги'),
    ('glutes', 'Ягодицы'),
    ('traps', 'Трапеции'),
    ('lats', 'Спина'),
  ];
  static const _difficulties = [
    ('Любая', null),
    ('Начальный', 'beginner'),
    ('Средний', 'intermediate'),
    ('Продвинутый', 'expert'),
  ];

  String _muscle = 'chest';
  String? _difficulty;
  List<Exercise> _exercises = [];
  Object? _error;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadExercises();
  }

  Future<void> _loadExercises() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final exercises = await _repository.getExercises(
        muscle: _muscle,
        difficulty: _difficulty,
      );
      if (!mounted) return;
      setState(() {
        _exercises = exercises;
        _isLoading = false;
      });
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isLoading = false;
      });
    }
  }

  void _showDetails(Exercise exercise) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                exercise.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _DetailChip(label: exercise.muscle),
                  _DetailChip(label: exercise.difficulty),
                  _DetailChip(label: exercise.equipment),
                ],
              ),
              const SizedBox(height: 20),
              Text('Как выполнять',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(exercise.instructions.isEmpty
                  ? 'Инструкция недоступна.'
                  : exercise.instructions),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildFilters(context),
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
                  ? RequestErrorView(error: _error!, onRetry: _loadExercises)
                  : _exercises.isEmpty
                      ? const EmptyStateView(
                          title: 'Упражнения не найдены',
                          message:
                              'Выберите другие фильтры и попробуйте снова.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: _exercises.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final exercise = _exercises[index];
                            return Card(
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () => _showDetails(exercise),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: Theme.of(context)
                                            .colorScheme
                                            .primaryContainer,
                                        child: const Icon(
                                          Icons.fitness_center_rounded,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              exercise.name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              '${exercise.muscle} · ${exercise.difficulty}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                            const SizedBox(height: 8),
                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.sports_gymnastics,
                                                  size: 16,
                                                ),
                                                const SizedBox(width: 6),
                                                Expanded(
                                                  child: Text(
                                                    exercise.equipment,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right_rounded),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
        ),
      ],
    );
  }

  Widget _buildFilters(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Группа мышц', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: _muscles
                    .map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(item.$2),
                          selected: _muscle == item.$1,
                          onSelected: (_) => setState(() => _muscle = item.$1),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),
            Text('Сложность', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: _difficulties
                    .map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(item.$1),
                          selected: _difficulty == item.$2,
                          onSelected: (_) =>
                              setState(() => _difficulty = item.$2),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _isLoading ? null : _loadExercises,
              icon: const Icon(Icons.search_rounded),
              label: const Text('Показать упражнения'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    if (label.isEmpty) return const SizedBox.shrink();
    return Chip(label: Text(label));
  }
}
