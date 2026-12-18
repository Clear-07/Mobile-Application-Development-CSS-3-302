import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book.dart';
import '../services/book_repository.dart';

class BookStore extends ChangeNotifier {
  BookStore(this._repo) {
    _connect();
    _loadSort();
  }
  final BookRepository _repo;
  static const _sortKey = 'sortByAuthor';

  List<Book> _books = [];
  bool sortByAuthor = false;
  late Stream<List<Book>> stream;

  List<Book> get books {
    String key(Book b) => (sortByAuthor ? b.author : b.title).toLowerCase();
    return [..._books]..sort((a, b) => key(a).compareTo(key(b)));
  }

  Book? find(String id) => _books.where((b) => b.id == id).firstOrNull;

  void _connect() {
    // Every snapshot updates the shared list, so list, detail and form agree.
    stream = _repo.watchAll().map((b) {
      _books = b;
      notifyListeners();
      return b;
    });
  }

  void reload() {
    _connect();
    notifyListeners();
  }

  Future<void> save(Book book) =>
      book.id.isEmpty ? _repo.create(book) : _repo.update(book);

  Future<void> delete(String id) => _repo.delete(id);

  Future<void> _loadSort() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      sortByAuthor = prefs.getBool(_sortKey) ?? false;
      notifyListeners();
    } catch (e) {
      debugPrint('Could not read setting: $e');
    }
  }

  Future<void> setSortByAuthor(bool value) async {
    sortByAuthor = value;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_sortKey, value);
    } catch (e) {
      debugPrint('Could not save setting: $e');
    }
  }
}
