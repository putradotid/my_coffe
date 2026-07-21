class CoffeeModel {
  final String id;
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
    return CoffeeModel(
      id: json['id'].toString(),
      nama: json['nama_kopi'],
      harga: json['harga'],
      deskripsi: json['deskripsi'],
      jenisKopi: json['jenis_kopi'],
      gambar: json['gambar'],
    );
  }
}
