import '../../catalog/models/book.dart';

class LibraryBook {
  final String id;
  final Book book;
  final String status;
  final String note;

  const LibraryBook({
    required this.id,
    required this.book,
    this.status = 'Want to read',
    this.note = '',
  });

  factory LibraryBook.fromJson(Map<String, dynamic> json) {
    return LibraryBook(
      id: json['id'] as String,
      book: Book.fromJson(json['book'] as Map<String, dynamic>),
      status: json['status'] as String,
      note: json['note'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'book': book.toJson(), 'status': status, 'note': note};
  }

  LibraryBook copyWith({String? status, String? note}) {
    return LibraryBook(
      id: id,
      book: book,
      status: status ?? this.status,
      note: note ?? this.note,
    );
  }
}
