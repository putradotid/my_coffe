import 'package:coffe_shop/admin-ui/screens/notification_screen.dart';
import 'package:coffe_shop/customer-ui/models/pesanan.dart';
import 'package:coffe_shop/customer-ui/services/pesanan_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/input_coffee_screen.dart';
import 'screens/chart_page.dart';
import 'screens/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee App UI',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Colors.grey),
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 1;

  static final List<Widget> _pages = <Widget>[
    const InputCoffeePageContent(),
    const CoffeeListPageContent(),
    const NotificationPageContent(),
    const ChartPageContent(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: _buildDialogContent(context),
        );
      },
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Text(
            'Logout',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
              color: Colors.brown,
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            'Apakah anda yakin ingin keluar?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16.0, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24.0),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Tidak',
                    style: TextStyle(
                      color: Colors.brown,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    // <-- 3. PERBAIKI FUNGSI LOGOUT DI SINI
                    // Kembali ke halaman login dan hapus semua halaman di atasnya
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                      (Route<dynamic> route) =>
                          false, // Hapus semua rute sebelumnya
                    );
                  },
                  child: const Text(
                    'Ya',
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
        ],
      ),
    );
  }

  PreferredSizeWidget? _buildAppBar() {
    switch (_selectedIndex) {
      case 1:
        return AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'Daftar Pemesanan Kopi ',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.red),
              onPressed: _showLogoutDialog,
            ),
            const SizedBox(width: 8),
          ],
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
        top: _selectedIndex != 1,
        bottom: false,
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Input',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notif',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'Chart',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.brown[600],
        unselectedItemColor: Colors.grey[400],
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 8,
      ),
    );
  }
}

class CoffeeListPageContent extends StatefulWidget {
  const CoffeeListPageContent({super.key});

  @override
  State<CoffeeListPageContent> createState() => _CoffeeListPageContentState();
}

class _CoffeeListPageContentState extends State<CoffeeListPageContent> {
  // Gunakan Future untuk mengambil data awal
  late Future<List<Pesanan>> _pesananFuture;
  // Simpan daftar dalam state lokal agar bisa dimodifikasi
  List<Pesanan> _pesananList = [];

  @override
  void initState() {
    super.initState();
    // Memuat data saat widget pertama kali dibuat
    _reloadData();
  }

  void _reloadData() {
    // Ambil data dari service
    _pesananFuture = PesananService.fetchPesanan();
    // Setelah data berhasil didapat, perbarui state list lokal kita
    _pesananFuture.then((data) {
      if (mounted) {
        setState(() {
          _pesananList = data;
        });
      }
    });
  }

  void _markAsFinished(Pesanan pesanan) async {
    try {
      // 1. Panggil service untuk update status di database
      await PesananService.updateStatusPesanan(pesanan.idPesanan);
      // 2. Jika berhasil, hapus item dari list lokal dan perbarui UI
      if (mounted) {
        setState(() {
          _pesananList.removeWhere((p) => p.idPesanan == pesanan.idPesanan);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Pesanan ${pesanan.idPesanan} telah diselesaikan.'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyelesaikan pesanan: $e')),
        );
      }
    }
  }

  void _deletePesanan(Pesanan pesanan) async {
    try {
      // 1. Panggil service untuk hapus data di database
      await PesananService.deletePesanan(pesanan.idPesanan);
      // 2. Jika berhasil, hapus item dari list lokal dan perbarui UI
      if (mounted) {
        setState(() {
          _pesananList.removeWhere((p) => p.idPesanan == pesanan.idPesanan);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Pesanan ${pesanan.idPesanan} telah dihapus.'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Gagal menghapus pesanan: $e')));
      }
    }
  }

  void _showDeleteConfirmation(Pesanan pesanan) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: Text(
            'Apakah Anda yakin ingin menghapus Pesanan ${pesanan.idPesanan} secara permanen?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                _deletePesanan(pesanan);
              },
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Pesanan>>(
      future: _pesananFuture,
      builder: (context, snapshot) {
        // Saat loading awal, tampilkan indikator
        if (snapshot.connectionState == ConnectionState.waiting &&
            _pesananList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // Jika ada error saat fetch awal
        if (snapshot.hasError && _pesananList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Terjadi kesalahan: ${snapshot.error}'),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed:
                      () => setState(() {
                        _reloadData();
                      }),
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }

        // Jika tidak ada pesanan
        if (_pesananList.isEmpty) {
          return const Center(child: Text('Belum ada pesanan aktif.'));
        }

        // Tampilkan daftar pesanan dari state lokal
        return ListView.builder(
          itemCount: _pesananList.length,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          itemBuilder: (context, index) {
            final pesanan = _pesananList[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 5.0),
              child: ListTile(
                leading: const Icon(Icons.coffee, color: Colors.brown),
                title: Text('Pesanan ${pesanan.idPesanan}'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('User ID: ${pesanan.idUser}'),
                    Text('Tanggal: ${pesanan.tanggalPesanan}'),
                    Text('Total: Rp${pesanan.totalHarga.toStringAsFixed(0)}'),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Tombol Selesai
                    IconButton(
                      icon: const Icon(
                        Icons.check_circle_outline,
                        color: Colors.green,
                      ),
                      tooltip: 'Selesaikan',
                      onPressed: () => _markAsFinished(pesanan),
                    ),
                    // Tombol Hapus
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      tooltip: 'Hapus',
                      onPressed: () => _showDeleteConfirmation(pesanan),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ITEM UNTUK DAFTAR KOPI
class CoffeeListItem extends StatelessWidget {
  final int menuNumber;
  final String coffeeName;

  const CoffeeListItem({
    super.key,
    required this.menuNumber,
    required this.coffeeName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: Colors.white,
            child: Icon(Icons.person_outline, size: 30, color: Colors.black),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Menu $menuNumber',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  coffeeName,
                  style: TextStyle(color: Colors.grey[700], fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const Icon(Icons.check_circle, color: Colors.blue),
          const SizedBox(width: 8),
          const Icon(Icons.delete_outline, color: Colors.red),
        ],
      ),
    );
  }
}
