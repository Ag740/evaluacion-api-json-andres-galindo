import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/post.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  //  Obtener lista de usuarios
  static Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users'));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((item) => User.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar usuarios');
    }
  }

  // Obtener posts filtrados por ID de usuario
  static Future<List<Post>> fetchPostsByUserId(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/posts?userId=$userId'));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((item) => Post.fromJson(item)).toList();
    } else {
      throw Exception('Error al cargar publicaciones');
    }
  }
}