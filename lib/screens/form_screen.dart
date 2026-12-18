import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../state/book_store.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key, this.book});
  final Book? book;

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.book?.title);
  late final _author = TextEditingController(text: widget.book?.author);
  late final _year = TextEditingController(text: widget.book?.year.toString());
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _year.dispose();
    super.dispose();
  }

  String? _required(String? v) => (v ?? '').trim().isEmpty ? 'Required' : null;

  String? _validYear(String? v) {
    final year = int.tryParse((v ?? '').trim());
    if (year == null || year < 1 || year > DateTime.now().year) return 'Enter a valid year';
    return null;
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await context.read<BookStore>().save(Book(
            id: widget.book?.id ?? '',
            title: _title.text.trim(),
            author: _author.text.trim(),
            year: int.parse(_year.text.trim()),
          ));
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Save failed. Try again.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.book == null ? 'Add book' : 'Edit book')),
      body: Form(
        key: _form,
        child: ListView(padding: const EdgeInsets.all(24), children: [
          TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: _required),
          TextFormField(
              controller: _author,
              decoration: const InputDecoration(labelText: 'Author'),
              validator: _required),
          TextFormField(
              controller: _year,
              decoration: const InputDecoration(labelText: 'Year'),
              keyboardType: TextInputType.number,
              validator: _validYear),
          const SizedBox(height: 24),
          FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Saving...' : 'Save')),
        ]),
      ),
    );
  }
}
