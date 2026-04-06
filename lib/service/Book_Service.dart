import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/BookModel.dart';

Future<List<BookModel>> fetchBooks(String query) async {
  final response = await http.get(
    Uri.parse('https://www.googleapis.com/books/v1/volumes?q=$query'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List items = data['items'];

    return items.map((e) => BookModel.fromJson(e)).toList();
  } else {
    throw Exception('Gagal ambil data');
  }
}