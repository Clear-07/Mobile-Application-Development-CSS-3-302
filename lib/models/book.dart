class Book {
  final String id;
  final String title;
  final String author;
  final int year;

  const Book({this.id = '', required this.title, required this.author, required this.year});

  factory Book.fromJson(Map<String, dynamic> json) => Book(
        id: json['id'] as String,
        title: json['title'] as String,
        author: json['author'] as String,
        year: json['year'] as int,
      );

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'author': author, 'year': year};
}
