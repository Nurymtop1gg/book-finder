import 'package:flutter/material.dart';

const useFakes = bool.fromEnvironment('USE_FAKES', defaultValue: false);

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.menu_book, size: 100),
          const SizedBox(height: 16),
          Text(
            'BookFinder',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 24),
          const ListTile(title: Text('Version'), subtitle: Text('1.1.0')),
          const ListTile(
            title: Text('Mode'),
            subtitle: Text(useFakes ? 'Fake' : 'Real API'),
          ),
          const ListTile(
            title: Text('Environment'),
            subtitle: Text(useFakes ? 'Offline demo' : 'Online'),
          ),
          const ListTile(
            title: Text('Catalog host'),
            subtitle: Text(useFakes ? 'Local' : 'openlibrary.org'),
          ),
          const ListTile(
            title: Text('Library storage'),
            subtitle: Text('Local storage'),
          ),
          const ListTile(title: Text('Developer'), subtitle: Text('Nurym')),
          const SizedBox(height: 16),
          const Text('Find books and manage your personal reading library.'),
        ],
      ),
    );
  }
}
