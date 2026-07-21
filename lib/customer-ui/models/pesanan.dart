class Pesanan {
  final int idPesanan;
  final int idUser;
  final String tanggalPesanan;
  final double totalHarga;
  final String status; // UBAH: Tambahkan properti status

  Pesanan({
    required this.idPesanan,
    required this.idUser,
    required this.tanggalPesanan,
    required this.totalHarga,
    required this.status, // UBAH: Tambahkan di constructor
  });

  factory Pesanan.fromJson(Map<String, dynamic> json) {
    return Pesanan(
      idPesanan: int.tryParse(json['id_pesanan'].toString()) ?? 0,
      idUser: int.tryParse(json['id_user'].toString()) ?? 0,
      tanggalPesanan: json['tanggal_pesanan'] ?? '-',
      totalHarga: double.tryParse(json['total_harga'].toString()) ?? 0.0,
      status: json['status'] ?? 'pending', // UBAH: Ambil data status dari JSON
    );
  }
}
