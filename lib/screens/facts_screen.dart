import 'package:flutter/material.dart';

import '../core/di/service_locator.dart';
import '../data/repositories/ninjas_repository.dart';
import 'widgets/request_state_view.dart';

class FactsScreen extends StatefulWidget {
  const FactsScreen({super.key});

  @override
  State<FactsScreen> createState() => _FactsScreenState();
}

class _FactsScreenState extends State<FactsScreen> {
  final NinjasRepository _repository = getIt<NinjasRepository>();
  int _limit = 5;
  List<String> _facts = [];
  Object? _error;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFacts();
  }

  Future<void> _loadFacts() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final facts = await _repository.getFacts(limit: _limit);
      if (!mounted) return;
      setState(() {
        _facts = facts;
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Количество фактов',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Chip(label: Text('$_limit')),
                  ],
                ),
                Slider(
                  value: _limit.toDouble(),
                  min: 1,
                  max: 10,
                  divisions: 9,
                  label: '$_limit',
                  onChanged: (value) => setState(() => _limit = value.round()),
                  onChangeEnd: (_) => _loadFacts(),
                ),
                Text(
                  'На бесплатном тарифе факты загружаются по одному.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _isLoading ? null : _loadFacts,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Загрузить'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filledTonal(
                      tooltip: 'Очистить список',
                      onPressed: _isLoading
                          ? null
                          : () => setState(() {
                                _facts = [];
                                _error = null;
                              }),
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadFacts,
            child: _isLoading
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(
                        height: 260,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ],
                  )
                : _error != null
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 320,
                            child: RequestErrorView(
                              error: _error!,
                              onRetry: _loadFacts,
                            ),
                          ),
                        ],
                      )
                    : _facts.isEmpty
                        ? ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: const [
                              SizedBox(
                                height: 320,
                                child: EmptyStateView(
                                  title: 'Список пуст',
                                  message:
                                      'Загрузите факты или потяните вниз для обновления.',
                                ),
                              ),
                            ],
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                            itemCount: _facts.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) => Card(
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Theme.of(context)
                                      .colorScheme
                                      .primaryContainer,
                                  foregroundColor:
                                      Theme.of(context).colorScheme.primary,
                                  child: Text('${index + 1}'),
                                ),
                                title: Text(_facts[index]),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                              ),
                            ),
                          ),
          ),
        ),
      ],
    );
  }
}
