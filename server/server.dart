import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final books = <String, Map<String, dynamic>>{};
  var nextId = 1;
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);
  print('Server running on http://localhost:8080');

  await for (final req in server) {
    final res = req.response;
    res.headers
      ..set('Access-Control-Allow-Origin', '*')
      ..set('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS')
      ..set('Access-Control-Allow-Headers', 'Content-Type')
      ..contentType = ContentType.json;
    try {
      final path = req.uri.pathSegments;
      final id = path.length > 1 ? path[1] : null;
      Object? out;
      if (req.method == 'OPTIONS') {
        out = {};
      } else if (path.isEmpty || path[0] != 'books') {
        res.statusCode = 404;
      } else if (req.method == 'GET' && id == null) {
        out = books.values.toList();
      } else if (req.method == 'POST' && id == null) {
        final body = jsonDecode(await utf8.decodeStream(req)) as Map<String, dynamic>;
        final newId = '${nextId++}';
        out = books[newId] = {...body, 'id': newId};
        res.statusCode = 201;
      } else if (id == null || !books.containsKey(id)) {
        res.statusCode = 404;
      } else if (req.method == 'GET') {
        out = books[id];
      } else if (req.method == 'PUT') {
        final body = jsonDecode(await utf8.decodeStream(req)) as Map<String, dynamic>;
        out = books[id] = {...body, 'id': id};
      } else if (req.method == 'DELETE') {
        books.remove(id);
        out = {};
      } else {
        res.statusCode = 405;
      }
      if (out != null) res.write(jsonEncode(out));
    } catch (_) {
      res.statusCode = 400;
    }
    await res.close();
  }
}
