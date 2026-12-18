import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/book_store.dart';
import 'form_screen.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.id});
  final String id;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Future<void> _delete() async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Delete this book?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(dialog, true), child: const Text('Delete')),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    try {
      await context.read<BookStore>().delete(widget.id);
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Delete failed. Try again.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final book = context.watch<BookStore>().find(widget.id);
    if (book == null) return Scaffold(appBar: AppBar());
    return Scaffold(
      appBar: AppBar(title: const Text('Book details'), actions: [
        IconButton(
          icon: const Icon(Icons.edit),
          tooltip: 'Edit',
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => FormScreen(book: book))),
        ),
        IconButton(icon: const Icon(Icons.delete), tooltip: 'Delete', onPressed: _delete),
      ]),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        Text(book.title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Text('Author: ${book.author}'),
        Text('Year: ${book.year}'),
      ]),
    );
  }
}
