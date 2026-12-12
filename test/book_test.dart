import 'package:flutter_test/flutter_test.dart';

import 'package:book_finder/features/catalog/models/book.dart';
import 'package:book_finder/features/catalog/repositories/fake_book_repository.dart';
import 'package:book_finder/features/catalog/providers/catalog_provider.dart';

void main() {
  test('Book fromJson parses data', () {
    final book = Book.fromJson({
      'key': '1',
      'title': '1984',
      'author_name': ['George Orwell'],
      'first_publish_year': 1949,
    });

    expect(book.title, '1984');
    expect(book.author, 'George Orwell');
    expect(book.year, 1949);
  });

  test('Book supports nullable year', () {
    final book = Book.fromJson({'key': '1', 'title': 'Test Book'});

    expect(book.year, isNull);
    expect(book.author, 'Unknown author');
  });

  test('Book toJson returns correct values', () {
    const book = Book(
      id: '1',
      title: '1984',
      author: 'George Orwell',
      year: 1949,
    );

    expect(book.toJson()['title'], '1984');
    expect(book.toJson()['first_publish_year'], 1949);
  });

  test('Fake repository returns all books', () async {
    final repository = FakeBookRepository();

    final books = await repository.searchBooks('');

    expect(books.length, 6);
  });

  test('Fake repository searches by author', () async {
    final repository = FakeBookRepository();

    final books = await repository.searchBooks('Kafka');

    expect(books.length, 1);
    expect(books.first.title, 'The Metamorphosis');
  });

  test('Fake repository returns empty list', () async {
    final repository = FakeBookRepository();

    final books = await repository.searchBooks('xyz123');

    expect(books, isEmpty);
  });

  test('CatalogProvider loads books', () async {
    final provider = CatalogProvider(FakeBookRepository());

    final future = provider.search('');

    expect(provider.isLoading, isTrue);

    await future;

    expect(provider.isLoading, isFalse);
    expect(provider.bookCount, 6);
    expect(provider.error, isNull);

    provider.dispose();
  });
}
