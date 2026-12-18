import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../state/book_store.dart';
import 'detail_screen.dart';
import 'form_screen.dart';
import 'settings_screen.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  void _open(BuildContext context, Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final store = context.watch<BookStore>();
    return Scaffold(
      appBar: AppBar(title: const Text('My books'), actions: [
              ]),
      drawer: Drawer(
        child: ListView(children: [
          const DrawerHeader(child: Text('My Books', style: TextStyle(fontSize: 24))),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Add book'),
            onTap: () {
              Navigator.pop(context);
              _open(context, const FormScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              _open(context, const SettingsScreen());
            },
          ),
          SwitchListTile(
            title: const Text('Sort by author'),
            value: store.sortByAuthor,
            onChanged: store.setSortByAuthor,
          ),
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _open(context, const FormScreen()),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Book>>(
        stream: store.stream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final books = store.books;
          if (snapshot.hasError) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('Could not load books. Check your connection.'),
                const SizedBox(height: 12),
                FilledButton(onPressed: store.reload, child: const Text('Retry')),
              ]),
            );
          }
          if (books.isEmpty) {
            return const Center(child: Text('No books yet. Tap + to add one.'));
          }
          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, i) => ListTile(
              leading: const Icon(Icons.menu_book),
              title: Text(books[i].title),
              subtitle: Text('${books[i].author}, ${books[i].year}'),
              onTap: () => _open(context, DetailScreen(id: books[i].id)),
            ),
          );
        },
      ),
    );
  }
}
