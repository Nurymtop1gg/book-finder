import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/book.dart';
import 'book_repository.dart';

class ApiBookRepository implements BookRepository {
  @override
  Future<List<Book>> searchBooks(String query) async {
    final uri = Uri.https('openlibrary.org', '/search.json', {
      'q': query.isEmpty ? 'literature' : query,
      'limit': '20',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    final docs = data['docs'] as List;

    return docs.map((item) {
      return Book.fromJson(item as Map<String, dynamic>);
    }).toList();
  }
}
