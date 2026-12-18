import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book.dart';

/// All Firestore access lives here, not in widgets.
class BookRepository {
  BookRepository({FirebaseFirestore? firestore})
      : _col = (firestore ?? FirebaseFirestore.instance).collection('books');
  final CollectionReference<Map<String, dynamic>> _col;

  Book _fromDoc(DocumentSnapshot<Map<String, dynamic>> d) =>
      Book.fromJson({...d.data()!, 'id': d.id});

  Map<String, dynamic> _data(Book b) => b.toJson()..remove('id');

  // Read: live stream of all books.
  Stream<List<Book>> watchAll() =>
      _col.snapshots().map((s) => s.docs.map(_fromDoc).toList());

  // Read: one book.
  Future<Book?> getOne(String id) async {
    final d = await _col.doc(id).get();
    return d.exists ? _fromDoc(d) : null;
  }

  Future<void> create(Book b) => _col.add(_data(b));
  Future<void> update(Book b) => _col.doc(b.id).update(_data(b));
  Future<void> delete(String id) => _col.doc(id).delete();
}
