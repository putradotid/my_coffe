import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:readmore/readmore.dart';

// --- PLACEHOLDER & DATA MODEL ---
// Bagian ini mendefinisikan model data, warna, dan data sementara
// agar kode bisa berjalan mandiri.

// Placeholder untuk colors.dart. Ganti dengan file asli Anda.
const Color xbackgroundColor = Color(0xFFF9F9F9);
const Color xprimaryColor = Color(0xFFC67C4E);
const Color xsecondaryColor = Color(0xFFA9A9A9);

// Data Model untuk Kopi dari API (Diperbarui untuk Detail Screen)
class CoffeeModel {
  final int id;
  final String nama;
  final String harga;
  final String deskripsi;
  final String jenisKopi;
  final String gambar;
  final String rate;
  final String review;

  CoffeeModel({
    required this.id,
    required this.nama,
    required this.harga,
    required this.deskripsi,
    required this.jenisKopi,
    required this.gambar,
    required this.rate,
    required this.review,
  });

  factory CoffeeModel.fromJson(Map<String, dynamic> json) {
    const String baseUrl = "https://4cf8-160-19-86-137.ngrok-free.app/api/kopi";

    return CoffeeModel(
      id: int.tryParse(json['id_kopi']?.toString() ?? '0') ?? 0,
      nama: json['nama_kopi'] ?? 'Nama Kopi Tidak Tersedia',
      harga: json['harga']?.toString() ?? '0.0',
      deskripsi: json['deskripsi'] ?? 'Deskripsi tidak tersedia.',
      jenisKopi: json['jenis_kopi'] ?? 'Kopi',
      gambar: baseUrl + (json['gambar'] ?? ''),
      rate: "4.8",
      review: "(230)",
    );
  }
}

class CoffeeDetailScreen extends StatefulWidget {
  final CoffeeModel coffee;
  const CoffeeDetailScreen({super.key, required this.coffee});

  @override
  State<CoffeeDetailScreen> createState() => _CoffeeDetailScreenState();
}

class _CoffeeDetailScreenState extends State<CoffeeDetailScreen> {
  String selectedIndex = 'HOT';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 15),
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new),
                ),
                const Text(
                  "Detail",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Icon(Iconsax.heart),
              ],
            ),
            const SizedBox(height: 25),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Hero(
                tag: widget.coffee.id,
                child: Image.network(
                  widget.coffee.gambar,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      width: double.infinity,
                      color: Colors.grey[200],
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey[400],
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.coffee.nama,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Hot",
                  style: TextStyle(fontSize: 12, color: xsecondaryColor),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Iconsax.star,
                          color: Colors.yellow,
                          size: 22,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          widget.coffee.rate,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          " ${widget.coffee.review}",
                          style: TextStyle(
                            fontSize: 12,
                            color: xsecondaryColor,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children:
                          ["bean", "milk"].map((e) {
                            return Container(
                              margin: const EdgeInsets.only(left: 12),
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                e == "bean" ? Iconsax.coffee : Iconsax.cup,
                                color: xprimaryColor,
                              ),
                            );
                          }).toList(),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Divider(indent: 5, endIndent: 5, color: Colors.black12),
              ],
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Description",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                ReadMoreText(
                  widget.coffee.deskripsi,
                  trimLength: 125,
                  trimMode: TrimMode.Length,
                  trimCollapsedText: " Read More",
                  trimExpandedText: " Read Less",
                  style: TextStyle(
                    fontSize: 15,
                    color: xsecondaryColor,
                    height: 1.5,
                  ),
                  moreStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: xprimaryColor,
                  ),
                  lessStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: xprimaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Variant",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children:
                      ['HOT'].map((e) {
                        bool isSelected = selectedIndex == e;
                        return GestureDetector(
                          onTap: () => setState(() => selectedIndex = e),
                          child: Container(
                            width: 80,
                            height: 40,
                            decoration: BoxDecoration(
                              color:
                                  isSelected
                                      ? xprimaryColor.withOpacity(0.1)
                                      : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color:
                                    isSelected ? xprimaryColor : Colors.black12,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              e,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color:
                                    isSelected ? xprimaryColor : Colors.black,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                ),
              ],
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 5),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Price",
                    textAlign: TextAlign.start,
                    style: TextStyle(color: xsecondaryColor),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "\$ ${widget.coffee.harga}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: xprimaryColor,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: xprimaryColor,
                minimumSize: Size(MediaQuery.of(context).size.width * 0.4, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Icon(Iconsax.shopping_bag, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
