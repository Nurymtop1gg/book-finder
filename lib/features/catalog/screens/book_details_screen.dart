import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/book.dart';
import '../../library/providers/library_provider.dart';

class BookDetailsScreen extends StatelessWidget {
  final Book book;

  const BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final library = context.watch<LibraryProvider>();

    final exists = library.books.any((item) => item.book.id == book.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Book Details')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.menu_book, size: 120),
          const SizedBox(height: 24),
          Text(
            book.title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Text('Author: ${book.author}'),
          const SizedBox(height: 8),
          Text('Year: ${book.year ?? "Unknown"}'),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: exists || library.isLoading
                ? null
                : () async {
                    await library.addBook(book);

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(library.error ?? 'Added to library'),
                      ),
                    );
                  },
            icon: const Icon(Icons.add),
            label: Text(exists ? 'Already in library' : 'Add to library'),
          ),
        ],
      ),
    );
  }
}
