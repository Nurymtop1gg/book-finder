import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:book_finder/features/catalog/models/book.dart';
import 'package:book_finder/features/library/models/library_book.dart';
import 'package:book_finder/features/library/repositories/fake_library_repository.dart';
import 'package:book_finder/features/library/providers/library_provider.dart';

void main() {
  const book = Book(
    id: '1',
    title: '1984',
    author: 'George Orwell',
    year: 1949,
  );

  const item = LibraryBook(id: '1', book: book);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('LibraryBook has default status', () {
    expect(item.status, 'Want to read');
  });

  test('LibraryBook copyWith changes status', () {
    final updated = item.copyWith(status: 'Completed');

    expect(updated.status, 'Completed');
    expect(item.status, 'Want to read');
  });

  test('LibraryBook JSON contains nested book', () {
    final restored = LibraryBook.fromJson(item.toJson());

    expect(restored.book.title, '1984');
    expect(restored.book.author, 'George Orwell');
  });

  test('Repository adds a book', () async {
    final repository = FakeLibraryRepository();

    await repository.add(item);

    expect(await repository.getAll(), hasLength(1));
  });

  test('Repository updates a book', () async {
    final repository = FakeLibraryRepository();

    await repository.add(item);

    await repository.update(item.copyWith(status: 'Completed'));

    final books = await repository.getAll();

    expect(books.first.status, 'Completed');
  });

  test('Repository deletes a book', () async {
    final repository = FakeLibraryRepository();

    await repository.add(item);
    await repository.delete(item.id);

    expect(await repository.getAll(), isEmpty);
  });

  test('Repository rejects duplicate books', () async {
    final repository = FakeLibraryRepository();

    await repository.add(item);

    await expectLater(repository.add(item), throwsException);
  });

  test('Provider counts completed books', () async {
    final provider = LibraryProvider(FakeLibraryRepository());

    await provider.addBook(book);

    expect(provider.totalBooks, 1);
    expect(provider.completedBooks, 0);

    await provider.updateBook(item.copyWith(status: 'Completed'));

    expect(provider.completedBooks, 1);

    provider.dispose();
  });
}
