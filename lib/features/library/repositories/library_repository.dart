import '../models/library_book.dart';

abstract class LibraryRepository {
  Future<List<LibraryBook>> getAll();

  Future<void> add(LibraryBook book);

  Future<void> update(LibraryBook book);

  Future<void> delete(String id);
}
