import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pesanan.dart';

class PesananService {
  static const String baseUrl =
      'https://4cf8-160-19-86-137.ngrok-free.app/api/pesanan';

  static Future<List<Pesanan>> fetchPesanan() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList
          .map((json) => Pesanan.fromJson(json))
          .where((pesanan) => pesanan.status != 'selesai')
          .toList();
    } else {
      throw Exception(
        'Gagal memuat data. Kode: ${response.statusCode}, Body: ${response.body}',
      );
    }
  }

  static Future<void> updateStatusPesanan(int id) async {
    final url = Uri.parse('$baseUrl/$id');
    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'status': 'selesai'}),
    );

    if (response.statusCode != 200) {
      // UBAH: Tambahkan detail error
      throw Exception(
        'Gagal mengupdate status. Kode: ${response.statusCode}, Body: ${response.body}',
      );
    }
  }

  static Future<void> deletePesanan(int id) async {
    final url = Uri.parse('$baseUrl/$id');
    final response = await http.delete(url);

    if (response.statusCode != 200) {
      // UBAH: Tambahkan detail error
      throw Exception(
        'Gagal menghapus pesanan. Kode: ${response.statusCode}, Body: ${response.body}',
      );
    }
  }
}
