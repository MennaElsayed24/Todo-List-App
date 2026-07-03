// lib/models/quote_model.dart

class Quote {
  final String text;
  final String author;

  Quote({required this.text, required this.author});

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['q'] ?? json['content'] ?? 'Stay focused and productive!',
      author: json['a'] ?? json['author'] ?? 'Unknown',
    );
  }
}
