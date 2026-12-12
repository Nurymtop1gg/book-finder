import '../models/book.dart';
import 'book_repository.dart';

class FakeBookRepository implements BookRepository {
  static const books = [
    Book(
      id: '1',
      title: 'Crime and Punishment',
      author: 'Fyodor Dostoevsky',
      year: 1866,
    ),
    Book(
      id: '2',
      title: 'The Master and Margarita',
      author: 'Mikhail Bulgakov',
      year: 1967,
    ),
    Book(
      id: '3',
      title: 'The Metamorphosis',
      author: 'Franz Kafka',
      year: 1915,
    ),
    Book(
      id: '4',
      title: 'Fathers and Sons',
      author: 'Ivan Turgenev',
      year: 1862,
    ),
    Book(id: '5', title: '1984', author: 'George Orwell', year: 1949),
    Book(
      id: '6',
      title: 'The Little Prince',
      author: 'Antoine de Saint-Exupery',
      year: 1943,
    ),
  ];

  @override
  Future<List<Book>> searchBooks(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final text = query.toLowerCase();

    return books.where((book) {
      return book.title.toLowerCase().contains(text) ||
          book.author.toLowerCase().contains(text);
    }).toList();
  }
}
