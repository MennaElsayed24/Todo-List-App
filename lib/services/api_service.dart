// lib/services/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote_model.dart';

class ApiService {
  static const String _baseUrl = 'https://zenquotes.io/api/random';

  /// Fetches a random motivational quote from ZenQuotes API
  Future<Quote> fetchRandomQuote() async {
    try {
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          return Quote.fromJson(data[0]);
        }
      }
      return _fallbackQuote();
    } catch (e) {
      return _fallbackQuote();
    }
  }

  Quote _fallbackQuote() {
    final quotes = [
      Quote(
          text: 'The secret of getting ahead is getting started.',
          author: 'Mark Twain'),
      Quote(
          text:
          'It always seems impossible until it\'s done.',
          author: 'Nelson Mandela'),
      Quote(
          text: 'Don\'t watch the clock; do what it does. Keep going.',
          author: 'Sam Levenson'),
      Quote(
          text: 'Productivity is never an accident.',
          author: 'Paul J. Meyer'),
      Quote(
          text: 'Focus on being productive instead of busy.',
          author: 'Tim Ferriss'),
    ];
    quotes.shuffle();
    return quotes.first;
  }
}
