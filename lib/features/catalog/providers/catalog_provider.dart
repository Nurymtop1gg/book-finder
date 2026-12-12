import 'package:flutter/foundation.dart';

import '../models/book.dart';
import '../repositories/book_repository.dart';

class CatalogProvider extends ChangeNotifier {
  final BookRepository repository;

  CatalogProvider(this.repository);

  List<Book> books = [];
  bool isLoading = false;
  String? error;

  String _lastQuery = '';

  int _requestId = 0;
  bool _disposed = false;

  int get bookCount => books.length;

  Future<void> search(String query) async {
    final requestId = ++_requestId;
    _lastQuery = query;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final result = await repository.searchBooks(query);

      if (_disposed || requestId != _requestId) return;

      books = result;
    } catch (e) {
      if (_disposed || requestId != _requestId) return;

      error = e.toString();
    } finally {
      if (!_disposed && requestId == _requestId) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> retry() => search(_lastQuery);

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
