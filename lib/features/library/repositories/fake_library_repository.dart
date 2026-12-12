import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/library_book.dart';
import 'library_repository.dart';

class FakeLibraryRepository implements LibraryRepository {
  static const String _key = 'my_library';

  @override
  Future<List<LibraryBook>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);

    if (data == null) return [];

    final items = jsonDecode(data) as List;

    return items.map((item) {
      return LibraryBook.fromJson(item as Map<String, dynamic>);
    }).toList();
  }

  Future<void> _save(List<LibraryBook> books) async {
    final prefs = await SharedPreferences.getInstance();

    final data = books.map((book) {
      return book.toJson();
    }).toList();

    await prefs.setString(_key, jsonEncode(data));
  }

  @override
  Future<void> add(LibraryBook book) async {
    final books = await getAll();

    if (books.any((item) => item.book.id == book.book.id)) {
      throw Exception('Book already exists');
    }

    books.add(book);
    await _save(books);
  }

  @override
  Future<void> update(LibraryBook book) async {
    final books = await getAll();

    final index = books.indexWhere((item) => item.id == book.id);

    if (index == -1) {
      throw Exception('Book not found');
    }

    books[index] = book;

    await _save(books);
  }

  @override
  Future<void> delete(String id) async {
    final books = await getAll();

    books.removeWhere((book) => book.id == id);

    await _save(books);
  }
}
