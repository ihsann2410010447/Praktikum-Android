import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/mata_kuliah.dart';

class ApiService {
  // Chrome: 127.0.0.1, emulator Android: 10.0.2.2
  final String baseUrl = 'http://127.0.0.1:8000/api/mata-kuliah';

  final Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<List<MataKuliah>> fetchMataKuliah() async {
    final response = await http.get(Uri.parse(baseUrl), headers: headers);
    if (response.statusCode != 200) {
      throw Exception('Gagal memuat mata kuliah: ${response.body}');
    }
    final List data = json.decode(response.body);
    return data.map((item) => MataKuliah.fromJson(item)).toList();
  }

  Future<void> createMataKuliah(MataKuliah mataKuliah) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: headers,
      body: json.encode(mataKuliah.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Gagal menyimpan: ${response.body}');
    }
  }

  Future<void> updateMataKuliah(int id, MataKuliah mataKuliah) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: headers,
      body: json.encode(mataKuliah.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Gagal mengubah: ${response.body}');
    }
  }

  Future<void> deleteMataKuliah(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$id'),
      headers: headers,
    );
    if (response.statusCode != 204) {
      throw Exception('Gagal menghapus: ${response.body}');
    }
  }
}
