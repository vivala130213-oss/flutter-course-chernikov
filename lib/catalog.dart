// Александр Юрьевич Черников • Flutter • ДЗ 4
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'fish.dart';

class Catalog {
  Uri get url {
    final u = Uri.parse(
      const String.fromEnvironment(
        'FISH_API',
        defaultValue: 'https://6ad6a2a2f71f154ac486ec36.mockapi.io/fishes',
      ),
    );
    if (u.host.isEmpty ||
        (u.scheme != 'https' && !(u.scheme == 'http' && u.host == '127.0.0.1')))
      throw const FormatException('FISH_API');
    return u;
  }

  Future<List<Fish>> load() async {
    final r = await http.get(url).timeout(const Duration(seconds: 15));
    if (r.statusCode != 200) throw Exception(r.statusCode);
    final items = jsonDecode(utf8.decode(r.bodyBytes)) as List;
    return items
        .map((m) => Fish.fromJson(m as Map<String, dynamic>))
        .toList()
        .reversed
        .toList();
  }

  Future<Fish> add(Fish f) async {
    final r = await http
        .post(
          url,
          headers: {'Content-Type': 'application/json; charset=utf-8'},
          body: jsonEncode(f.toJson()),
        )
        .timeout(const Duration(seconds: 15));
    if (r.statusCode != 201 && r.statusCode != 200)
      throw Exception(r.statusCode);
    return Fish.fromJson(
      jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>,
    );
  }
}
