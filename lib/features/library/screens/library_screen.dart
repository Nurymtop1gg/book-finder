import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/library_book.dart';
import '../providers/library_provider.dart';
import 'edit_book_screen.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final library = context.watch<LibraryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Library')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total: ${library.totalBooks} | '
              'Completed: ${library.completedBooks}',
            ),
          ),
          Expanded(child: _buildContent(context, library)),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, LibraryProvider library) {
    if (library.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (library.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(library.error ?? ''),
            ElevatedButton(
              onPressed: library.loadBooks,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (library.books.isEmpty) {
      return const Center(child: Text('Add books from the catalog'));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 600) {
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 100,
            ),
            itemCount: library.books.length,
            itemBuilder: (context, index) {
              return _bookTile(context, library.books[index]);
            },
          );
        }

        return ListView.builder(
          itemCount: library.books.length,
          itemBuilder: (context, index) {
            return _bookTile(context, library.books[index]);
          },
        );
      },
    );
  }

  Widget _bookTile(BuildContext context, LibraryBook item) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.book),
        title: Text(item.book.title),
        subtitle: Text(item.status),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EditBookScreen(item: item)),
          );
        },
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () => _delete(context, item),
        ),
      ),
    );
  }

  Future<void> _delete(BuildContext context, LibraryBook item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete book?'),
        content: Text('Remove ${item.book.title}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<LibraryProvider>().deleteBook(item.id);
    }
  }
}
