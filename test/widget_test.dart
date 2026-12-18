import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_books/models/book.dart';
import 'package:my_books/services/book_repository.dart';

void main() {
  test('Book survives toJson and fromJson', () {
    const book = Book(id: '1', title: 'Dune', author: 'Herbert', year: 1965);
    expect(Book.fromJson(book.toJson()).toJson(), book.toJson());
  });

  test('create, update and delete work', () async {
    final repo = BookRepository(firestore: FakeFirebaseFirestore());
    await repo.create(const Book(title: 'Dune', author: 'Herbert', year: 1965));
    var books = await repo.watchAll().first;
    expect(books.single.title, 'Dune');

    final b = books.single;
    await repo.update(Book(id: b.id, title: 'Emma', author: b.author, year: b.year));
    expect((await repo.getOne(b.id))!.title, 'Emma');

    await repo.delete(b.id);
    expect(await repo.watchAll().first, isEmpty);
  });
}
