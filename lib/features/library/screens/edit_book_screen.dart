import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/library_book.dart';
import '../providers/library_provider.dart';

class EditBookScreen extends StatefulWidget {
  final LibraryBook item;

  const EditBookScreen({super.key, required this.item});

  @override
  State<EditBookScreen> createState() => _EditBookScreenState();
}

class _EditBookScreenState extends State<EditBookScreen> {
  final _formKey = GlobalKey<FormState>();

  late String _status;
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();

    _status = widget.item.status;
    _noteController = TextEditingController(text: widget.item.note);
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final library = context.read<LibraryProvider>();

    final updated = widget.item.copyWith(
      status: _status,
      note: _noteController.text.trim(),
    );

    await library.updateBook(updated);

    if (!mounted) return;

    if (library.error == null) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(library.error ?? 'Error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final library = context.watch<LibraryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Book')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              widget.item.book.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            DropdownButtonFormField<String>(
              initialValue: _status,
              decoration: const InputDecoration(
                labelText: 'Reading status',
                border: OutlineInputBorder(),
              ),
              items: ['Want to read', 'Reading', 'Completed'].map((status) {
                return DropdownMenuItem(value: status, child: Text(status));
              }).toList(),
              onChanged: library.isLoading
                  ? null
                  : (value) {
                      setState(() {
                        _status = value ?? _status;
                      });
                    },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _noteController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if ((value?.length ?? 0) > 200) {
                  return 'Maximum 200 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: library.isLoading ? null : _save,
              child: const Text('Save changes'),
            ),
          ],
        ),
      ),
    );
  }
}
