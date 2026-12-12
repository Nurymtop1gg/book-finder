import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/catalog_provider.dart';
import 'book_details_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  Timer? _debounce;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<CatalogProvider>().search('');
      }
    });
  }

  void _onSearch(String query) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        context.read<CatalogProvider>().search(query);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Book Catalog')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: _onSearch,
              decoration: const InputDecoration(
                hintText: 'Search books...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Text('Books found: ${catalog.bookCount}'),
          const SizedBox(height: 8),
          Expanded(child: _buildContent(catalog)),
        ],
      ),
    );
  }

  Widget _buildContent(CatalogProvider catalog) {
    if (catalog.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (catalog.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(catalog.error ?? ''),
            ElevatedButton(
              onPressed: catalog.retry,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (catalog.books.isEmpty) {
      return const Center(child: Text('No books found'));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 600) {
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 100,
            ),
            itemCount: catalog.books.length,
            itemBuilder: (context, index) {
              return _bookCard(catalog, index);
            },
          );
        }

        return ListView.builder(
          itemCount: catalog.books.length,
          itemBuilder: (context, index) {
            return _bookCard(catalog, index);
          },
        );
      },
    );
  }

  Widget _bookCard(CatalogProvider catalog, int index) {
    final book = catalog.books[index];

    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.menu_book, size: 40),
        title: Text(book.title),
        subtitle: Text(book.author),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => BookDetailsScreen(book: book)),
          );
        },
      ),
    );
  }
}
