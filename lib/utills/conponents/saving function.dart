import 'package:flutter/material.dart';

class QuoteService {
  static final List<String> quotes = [];
  static int currentIndex = 0;

  static String get currentQuote {
    if (quotes.isEmpty) return 'The only journey is the one within.';
    return quotes[currentIndex];
  }

  static void nextQuote() {
    if (quotes.isEmpty) return;
    currentIndex = (currentIndex + 1) % quotes.length;
  }

  static void deleteQuote(int index) {
    if (index >= 0 && index < quotes.length) {
      quotes.removeAt(index);
      if (currentIndex >= quotes.length && currentIndex > 0) {
        currentIndex = quotes.length - 1;
      }
    }
  }

  static void saveQuote({
    required BuildContext context,
    required String quote,
    required VoidCallback onSuccess,
  }) {
    final trimmed = quote.trim();
    if (trimmed.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write a quote first!')),
      );
      return;
    }

    quotes.add(trimmed);
    onSuccess();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Quote saved!'),
        backgroundColor: Colors.green,
      ),
    );
  }
}