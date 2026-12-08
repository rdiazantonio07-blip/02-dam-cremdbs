import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user.dart';

class UserService {
  Future<List<User>> fetchUsers() async {
    final uri = Uri.https('dummyjson.com', '/users', {'limit': '0'});
    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception(
        'No se pudieron cargar los usuarios (HTTP ${response.statusCode}).',
      );
    }

    final data =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final users = data['users'] as List<dynamic>;

    return users
        .map((item) => User.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
