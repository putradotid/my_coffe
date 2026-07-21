// home_screen.dart

// --- TAMBAHAN ---
// Impor yang dibutuhkan untuk state management dan halaman keranjang
import 'package:coffe_shop/customer-ui/pages/shopping_screen.dart';
import 'package:coffe_shop/customer-ui/provider/cart_provider.dart';
// import 'package:coffe_shop/providers/cart_provider.dart';
import 'package:provider/provider.dart';
// --- AKHIR TAMBAHAN ---

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:iconsax/iconsax.dart';

// Definisi warna dan model tidak berubah
const Color xbackgroundColor = Color(0xFFF9F9F9);
const Color xprimaryColor = Color(0xFFC67C4E);
const Color xsecondaryColor = Color(0xFFA9A9A9);

class CoffeeModel {
  final int id;
  final String nama;
  final String harga;
  final String deskripsi;
  final String jenisKopi;
  final String gambar;

  CoffeeModel({
    required this.id,
    required this.nama,
    required this.harga,
    required this.deskripsi,
    required this.jenisKopi,
    required this.gambar,
  });

  factory CoffeeModel.fromJson(Map<String, dynamic> json) {
    // Pastikan URL ngrok Anda masih sama atau perbarui jika perlu
    const String imageBaseUrl =
        "https://4cf8-160-19-86-137.ngrok-free.app/uploads/kopi";
    return CoffeeModel(
      id: int.tryParse(json['id_kopi']?.toString() ?? '0') ?? 0,
      nama: json['nama_kopi'] ?? 'Nama Kopi Tidak Tersedia',
      harga: json['harga']?.toString() ?? '0.0',
      deskripsi: json['deskripsi'] ?? '',
      jenisKopi: json['jenis_kopi'] ?? 'Kopi',
      gambar: "$imageBaseUrl/${json['gambar'] ?? ''}",
    );
  }
}

class CoffeeDetailScreen extends StatelessWidget {
  final CoffeeModel coffee;
  const CoffeeDetailScreen({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Detail',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                // --- Kode Tampilan Detail (Tidak Ada Perubahan Struktur) ---
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Hero(
                        tag: coffee.id,
                        child: Image.network(
                          coffee.gambar,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                coffee.nama,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                coffee.jenisKopi,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF9F2ED),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.local_cafe,
                            color: Color(0xFFC67C4E),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF9F2ED),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.opacity,
                            color: Color(0xFFC67C4E),
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 40, color: Color(0xFFEAEAEA)),
                    const Text(
                      "Description",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text.rich(
                      TextSpan(
                        text:
                            coffee.deskripsi.length > 150
                                ? '${coffee.deskripsi.substring(0, 150)}... '
                                : coffee.deskripsi,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                          height: 1.6,
                        ),
                        children: [
                          TextSpan(
                            text: "Read More",
                            style: const TextStyle(
                              color: Color(0xFFC67C4E),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        "Variant",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF5EE),
                          border: Border.all(color: const Color(0xFFC67C4E)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          "HOT",
                          style: TextStyle(
                            color: Color(0xFFC67C4E),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
          // --- Bagian Bawah (Bottom Bar) ---
          Container(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Price',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      // Menggunakan format Rupiah
                      "Rp${coffee.harga}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFC67C4E),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 200,
                  height: 60,
                  child: ElevatedButton(
                    // --- PERUBAHAN LOGIKA ---
                    onPressed: () {
                      // 1. Panggil provider untuk menambahkan item ke keranjang
                      Provider.of<CartProvider>(
                        context,
                        listen: false,
                      ).addToCart(coffee);

                      // 2. Tampilkan notifikasi bahwa item berhasil ditambahkan
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${coffee.nama} ditambahkan ke keranjang',
                          ),
                          duration: const Duration(seconds: 2),
                          action: SnackBarAction(
                            label: 'Lihat',
                            textColor: xprimaryColor,
                            onPressed: () {
                              // Navigasi ke keranjang
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ShoppingScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                    // --- AKHIR PERUBAHAN LOGIKA ---
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC67C4E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Add to Cart',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Widget CoffeeAppHomeScreen dan bawahannya (Tidak Ada Perubahan Struktur) ---
class CoffeeAppHomeScreen extends StatefulWidget {
  const CoffeeAppHomeScreen({super.key});

  @override
  State<CoffeeAppHomeScreen> createState() => _CoffeeAppHomeScreenState();
}

class _CoffeeAppHomeScreenState extends State<CoffeeAppHomeScreen> {
  int selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: xbackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _HeaderSection(),
            _CategorySection(
              selectedIndex: selectedCategoryIndex,
              onCategorySelected: (index) {
                setState(() {
                  selectedCategoryIndex = index;
                });
              },
            ),
            _CoffeeGridSection(),
          ],
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 25),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF131313), Color(0xFF313131)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Location",
            style: TextStyle(color: xsecondaryColor, fontSize: 12),
          ),
          const SizedBox(height: 4),
          const Row(
            children: [
              Text(
                "Bilzen, Tanjungbalai",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 4),
              Icon(Iconsax.arrow_down_1, color: Colors.white, size: 16),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: TextField(
                  style: const TextStyle(color: Colors.white70),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Iconsax.search_normal_1,
                      color: Colors.white,
                      size: 20,
                    ),
                    hintText: "Search coffee",
                    hintStyle: TextStyle(color: xsecondaryColor),
                    filled: true,
                    fillColor: const Color(0xFF313131),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: xprimaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Iconsax.setting_4,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

const List<String> coffeeCategories = [
  'All Coffee',
  'Machiatto',
  'Latte',
  'Americano',
];

class _CategorySection extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;

  const _CategorySection({
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF313131),
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: SizedBox(
        height: 35,
        child: ListView.builder(
          itemCount: coffeeCategories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            bool isActive = selectedIndex == index;
            return GestureDetector(
              onTap: () => onCategorySelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.only(
                  left: index == 0 ? 20 : 8,
                  right: index == coffeeCategories.length - 1 ? 20 : 8,
                ),
                decoration: BoxDecoration(
                  color: isActive ? xprimaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                child: Text(
                  coffeeCategories[index],
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isActive ? Colors.white : xsecondaryColor,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CoffeeGridSection extends StatefulWidget {
  @override
  State<_CoffeeGridSection> createState() => _CoffeeGridSectionState();
}

class _CoffeeGridSectionState extends State<_CoffeeGridSection> {
  late Future<List<CoffeeModel>> _coffeeFuture;

  @override
  void initState() {
    super.initState();
    _coffeeFuture = fetchKopi();
  }

  Future<List<CoffeeModel>> fetchKopi() async {
    final response = await http.get(
      Uri.parse('https://4cf8-160-19-86-137.ngrok-free.app/api/kopi'),
    );
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => CoffeeModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data kopi dari server');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CoffeeModel>>(
      future: _coffeeFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(50.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text('Tidak ada produk kopi yang tersedia.'),
          );
        }

        final coffeeList = snapshot.data!;

        return LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = constraints.maxWidth < 600 ? 2 : 3;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: coffeeList.length,
              padding: const EdgeInsets.all(20),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: 20,
                crossAxisSpacing: 15,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                final coffee = coffeeList[index];
                return _CoffeeCard(coffee: coffee);
              },
            );
          },
        );
      },
    );
  }
}

class _CoffeeCard extends StatelessWidget {
  final CoffeeModel coffee;

  const _CoffeeCard({required this.coffee});

  // --- PERUBAHAN LOGIKA ---
  Future<void> addToCart(BuildContext context) async {
    if (!context.mounted) return;

    // 1. Baris Kunci: Panggil provider untuk menambahkan item secara nyata
    Provider.of<CartProvider>(context, listen: false).addToCart(coffee);

    // 2. Tampilkan notifikasi (logika ini sudah benar dari awal)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${coffee.nama} ditambahkan ke keranjang'),
        action: SnackBarAction(
          label: 'Lihat',
          textColor: xprimaryColor,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ShoppingScreen()),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CoffeeDetailScreen(coffee: coffee),
            ),
          ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: coffee.id,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.network(
                  coffee.gambar,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (_, __, ___) => Container(
                        height: 140,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported),
                      ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          coffee.nama,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          coffee.jenisKopi,
                          style: TextStyle(
                            fontSize: 12,
                            color: xsecondaryColor,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Rp${coffee.harga}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0xFF2F4B4E),
                          ),
                        ),
                        GestureDetector(
                          // Pemanggilan onTap tidak berubah, karena logika sudah diperbaiki di dalam fungsinya
                          onTap: () => addToCart(context),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: xprimaryColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
