class Quote {
  const Quote({
    required this.text,
    required this.author,
    required this.category,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    final categories = json['categories'];
    return Quote(
      text: json['quote'] as String? ?? '',
      author: json['author'] as String? ?? 'Неизвестный автор',
      category: categories is List
          ? categories.whereType<String>().join(', ')
          : json['category'] as String? ?? '',
    );
  }

  final String text;
  final String author;
  final String category;

  @override
  bool operator ==(Object other) =>
      other is Quote && text == other.text && author == other.author;

  @override
  int get hashCode => Object.hash(text, author);
}
