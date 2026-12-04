import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/di/service_locator.dart';
import '../data/models/quote.dart';
import '../data/repositories/ninjas_repository.dart';
import 'widgets/request_state_view.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  final NinjasRepository _repository = getIt<NinjasRepository>();
  static const _categories = [
    ('inspirational', 'Вдохновение'),
    ('love', 'Любовь'),
    ('life', 'Жизнь'),
    ('success', 'Успех'),
    ('relationships', 'Отношения'),
    ('wisdom', 'Мудрость'),
  ];

  String _category = 'inspirational';
  List<Quote> _quotes = [];
  final Set<Quote> _favorites = {};
  Object? _error;
  bool _isLoading = true;
  bool _showFavorites = false;

  @override
  void initState() {
    super.initState();
    _loadQuotes();
  }

  Future<void> _loadQuotes() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final quotes = await _repository.getQuotes(category: _category);
      if (!mounted) return;
      setState(() {
        _quotes = quotes;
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

  void _copyQuote(Quote quote) {
    Clipboard.setData(ClipboardData(text: '"${quote.text}" — ${quote.author}'));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Цитата скопирована')));
  }

  @override
  Widget build(BuildContext context) {
    final visibleQuotes = _showFavorites ? _favorites.toList() : _quotes;
    return Column(
      children: [
        _buildControls(context),
        Expanded(
          child: _isLoading && !_showFavorites
              ? const Center(child: CircularProgressIndicator())
              : !_showFavorites && _error != null
                  ? RequestErrorView(error: _error!, onRetry: _loadQuotes)
                  : visibleQuotes.isEmpty
                      ? EmptyStateView(
                          title: _showFavorites
                              ? 'Пока нет избранных цитат'
                              : 'Цитат не найдено',
                          message: _showFavorites
                              ? 'Нажимайте на сердечко, чтобы сохранить цитату.'
                              : 'Попробуйте выбрать другую категорию.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: visibleQuotes.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final quote = visibleQuotes[index];
                            final isFavorite = _favorites.contains(quote);
                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.format_quote_rounded,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      size: 30,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      quote.text,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(height: 1.4),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      '— ${quote.author}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Chip(label: Text(quote.category)),
                                        const Spacer(),
                                        IconButton(
                                          tooltip: 'Скопировать',
                                          onPressed: () => _copyQuote(quote),
                                          icon: const Icon(Icons.copy_rounded),
                                        ),
                                        IconButton(
                                          tooltip: isFavorite
                                              ? 'Убрать из избранного'
                                              : 'В избранное',
                                          onPressed: () {
                                            setState(() {
                                              if (isFavorite) {
                                                _favorites.remove(quote);
                                              } else {
                                                _favorites.add(quote);
                                              }
                                            });
                                          },
                                          icon: Icon(
                                            isFavorite
                                                ? Icons.favorite_rounded
                                                : Icons.favorite_border_rounded,
                                            color: isFavorite
                                                ? Theme.of(context)
                                                    .colorScheme
                                                    .error
                                                : null,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
        ),
      ],
    );
  }

  Widget _buildControls(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: false,
                  icon: Icon(Icons.view_stream_rounded),
                  label: Text('Лента'),
                ),
                ButtonSegment(
                  value: true,
                  icon: Icon(Icons.favorite_rounded),
                  label: Text('Избранное'),
                ),
              ],
              selected: {_showFavorites},
              onSelectionChanged: (selection) {
                setState(() => _showFavorites = selection.first);
              },
            ),
            if (!_showFavorites) ...[
              const SizedBox(height: 12),
              Text('Категория', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: _categories.map((item) {
                  return ChoiceChip(
                    label: Text(item.$2),
                    selected: _category == item.$1,
                    onSelected: _isLoading
                        ? null
                        : (_) {
                            setState(() => _category = item.$1);
                            _loadQuotes();
                          },
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
