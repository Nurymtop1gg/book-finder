class Book {
  final String id;
  final String title;
  final String author;
  final int? year;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    this.year,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['key'] as String,
      title: json['title'] as String,
      author: (json['author_name'] as List?)?.join(', ') ?? 'Unknown author',
      year: json['first_publish_year'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': id,
      'title': title,
      'author_name': [author],
      'first_publish_year': year,
    };
  }
}
