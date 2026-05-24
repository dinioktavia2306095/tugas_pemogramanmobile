import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  // 1. GET - Mengambil Semua Data / Post
  Future<List<dynamic>> getPosts() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Gagal mengambil data dari server");
    }
  }

  // 2. POST - Membuat Data Baru (Simulasi)
  Future<Map<String, dynamic>> createPost(String title, String body, int userId) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json; charset=UTF-8"},
      body: jsonEncode({
        'title': title,
        'body': body,
        'userId': userId,
      }),
    );
    if (response.statusCode == 201) {
      return json.decode(response.body);
    } else {
      throw Exception("Gagal membuat data baru");
    }
  }

  // 3. PUT - Memperbarui Data Secara Keseluruhan (Simulasi)
  Future<Map<String, dynamic>> updatePost(int id, String title, String body, int userId) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json; charset=UTF-8"},
      body: jsonEncode({
        'id': id,
        'title': title,
        'body': body,
        'userId': userId,
      }),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Gagal memperbarui data");
    }
  }

  // 4. DELETE - Menghapus Data (Simulasi)
  Future<bool> deletePost(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}