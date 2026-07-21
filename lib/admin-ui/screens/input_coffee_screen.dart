import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

class KategoriModel {
  final int id;
  final String nama;

  KategoriModel({required this.id, required this.nama});

  factory KategoriModel.fromJson(Map<String, dynamic> json) {
    return KategoriModel(
      id: int.parse(json['id_kategori'].toString()),
      nama: json['nama_kategori'],
    );
  }
}

class InputCoffeePageContent extends StatefulWidget {
  const InputCoffeePageContent({super.key});

  @override
  State<InputCoffeePageContent> createState() => _InputCoffeePageContentState();
}

class _InputCoffeePageContentState extends State<InputCoffeePageContent> {
  List<KategoriModel> kategoriList = [];
  KategoriModel? selectedKategori;

  final List<String> jenisCoffees = ['Arabika', 'Robusta'];
  String? selectedJenisCoffee;

  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();
  final _deskripsiController = TextEditingController();
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    fetchKategori();
  }

  Future<void> fetchKategori() async {
    try {
      final response = await http.get(
        Uri.parse('https://4cf8-160-19-86-137.ngrok-free.app/api/kategori'),
        // Tambahkan header ini untuk menghindari masalah dengan halaman peringatan ngrok
        headers: {'ngrok-skip-browser-warning': 'true'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          kategoriList =
              data.map((item) => KategoriModel.fromJson(item)).toList();
        });
      } else {
        // --- TAMBAHAN UNTUK DEBUGGING ---
        // Cetak informasi error ke Debug Console
        print('Gagal memuat kategori. Status Code: ${response.statusCode}');
        print('Response Body: ${response.body}');
        // --- AKHIR TAMBAHAN ---

        if (mounted) {
          // Pastikan widget masih ada di tree
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Gagal memuat kategori')),
          );
        }
      }
    } catch (e) {
      // Menangkap error koneksi (misal: tidak ada internet, ngrok mati)
      print('Terjadi error koneksi: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error koneksi: $e')));
      }
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _submitData() async {
    if (selectedKategori == null || selectedJenisCoffee == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Kategori dan jenis kopi harus dipilih")),
      );
      return;
    }

    final uri = Uri.parse('https://4cf8-160-19-86-137.ngrok-free.app/api/kopi');

    final request =
        http.MultipartRequest('POST', uri)
          ..fields['nama_kopi'] = _namaController.text
          ..fields['harga'] = _hargaController.text
          ..fields['deskripsi'] = _deskripsiController.text
          ..fields['id_kategori'] = selectedKategori!.id.toString()
          ..fields['jenis_kopi'] = selectedJenisCoffee!;

    if (_selectedImage != null) {
      final mimeType = lookupMimeType(_selectedImage!.path);
      final mimeSplit = mimeType?.split('/');
      if (mimeSplit != null && mimeSplit.length == 2) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'gambar',
            _selectedImage!.path,
            contentType: MediaType(mimeSplit[0], mimeSplit[1]),
          ),
        );
      }
    }

    final response = await request.send();
    final responseData = await http.Response.fromStream(response);
    final responseJson = json.decode(responseData.body);

    if (response.statusCode == 200 ||
        (responseJson['message']?.toString().toLowerCase().contains(
              "berhasil",
            ) ??
            false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(responseJson['message'] ?? "Data berhasil dikirim"),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Gagal: ${responseJson['message'] ?? responseData.body}",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Input Coffee',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // Dropdown Kategori
          const Text(
            'Kategori Coffee',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<KategoriModel>(
            decoration: InputDecoration(
              hintText: 'Pilih Kategori',
              prefixIcon: const Icon(
                Icons.category_outlined,
                color: Colors.grey,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            items:
                kategoriList.map((KategoriModel kategori) {
                  return DropdownMenuItem<KategoriModel>(
                    value: kategori,
                    child: Text(kategori.nama),
                  );
                }).toList(),
            onChanged: (KategoriModel? value) {
              setState(() {
                selectedKategori = value;
              });
            },
            value: selectedKategori,
          ),

          const SizedBox(height: 24),

          // Dropdown Jenis Kopi
          const Text(
            'Jenis Coffee',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              hintText: 'Pilih Jenis Coffee',
              prefixIcon: const Icon(
                Icons.local_cafe_outlined,
                color: Colors.grey,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            items:
                jenisCoffees.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
            onChanged: (String? value) {
              setState(() {
                selectedJenisCoffee = value;
              });
            },
            value: selectedJenisCoffee,
          ),

          const SizedBox(height: 24),

          // Nama Coffee
          const Text(
            'Nama Coffee',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _namaController,
            decoration: InputDecoration(
              hintText: 'Nama Coffee',
              prefixIcon: const Icon(Icons.coffee_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Harga
          const Text(
            'Harga Coffee',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _hargaController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Harga Coffee',
              prefixIcon: const Icon(Icons.attach_money),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Deskripsi
          const Text(
            'Deskripsi',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _deskripsiController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Deskripsi Coffee',
              prefixIcon: const Icon(Icons.description_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              alignLabelWithHint: true,
            ),
          ),

          const SizedBox(height: 24),

          // Foto
          const Text(
            'Foto Produk',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: _pickImage,
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child:
                  _selectedImage != null
                      ? Image.file(_selectedImage!, fit: BoxFit.cover)
                      : Center(
                        child: Icon(
                          Icons.image_outlined,
                          size: 50,
                          color: Colors.grey.shade400,
                        ),
                      ),
            ),
          ),

          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submitData,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[300],
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: const Text(
                'Add Produk',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
