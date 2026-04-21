import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/obat.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:5000/api';

  // GET semua obat
  Future<List<Obat>> getObat() async {
    final response = await http.get(Uri.parse('$baseUrl/obat'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Obat.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data obat');
    }
  }

  // CREATE
  Future<void> createObat(Obat obat) async {
    final response = await http.post(
      Uri.parse('$baseUrl/obat'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(obat.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal menambah obat');
    }
  }

  // UPDATE
  Future<void> updateObat(int id, Obat obat) async {
    final response = await http.put(
      Uri.parse('$baseUrl/obat/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(obat.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal update obat');
    }
  }

  // DELETE
  Future<void> deleteObat(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/obat/$id'));
    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus obat');
    }
  }
}