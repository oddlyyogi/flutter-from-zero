class Idea {
  const Idea({required this.name, required this.emoji});

  factory Idea.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'name': String name, 'emoji': String emoji} => Idea(
        name: name,
        emoji: emoji,
      ),
      _ => throw const FormatException('Not an idea'),
    };
  }

  final String name;
  final String emoji;
}
