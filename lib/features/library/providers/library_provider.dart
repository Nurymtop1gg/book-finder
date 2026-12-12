import 'package:flutter/foundation.dart';

import '../../catalog/models/book.dart';
import '../models/library_book.dart';
import '../repositories/library_repository.dart';

class LibraryProvider extends ChangeNotifier {
  final LibraryRepository repository;

  LibraryProvider(this.repository);

  List<LibraryBook> books = [];

  bool isLoading = false;
  String? error;

  int get totalBooks => books.length;

  int get completedBooks {
    return books.where((book) {
      return book.status == 'Completed';
    }).length;
  }

  Future<void> loadBooks() async {
    await _execute(() async {});
  }

  Future<void> addBook(Book book) async {
    await _execute(() async {
      final item = LibraryBook(id: book.id, book: book);

      await repository.add(item);
    });
  }

  Future<void> updateBook(LibraryBook book) async {
    await _execute(() async {
      await repository.update(book);
    });
  }

  Future<void> deleteBook(String id) async {
    await _execute(() async {
      await repository.delete(id);
    });
  }

  Future<void> _execute(Future<void> Function() action) async {
    if (isLoading) return;

    isLoading = true;
    error = null;

    notifyListeners();

    try {
      await action();
      books = await repository.getAll();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
