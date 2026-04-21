class Obat {
  final int id;
  final String nama;
  final int stok;
  final double harga;
  final String tanggalKadaluarsa;

  Obat({
    required this.id,
    required this.nama,
    required this.stok,
    required this.harga,
    required this.tanggalKadaluarsa,
  });

  factory Obat.fromJson(Map<String, dynamic> json) {
    return Obat(
      id: json['id'],
      nama: json['nama'],
      stok: json['stok'],
      harga: double.parse(json['harga'].toString()),
      tanggalKadaluarsa: json['tanggal_kadaluarsa'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'nama': nama,
    'stok': stok,
    'harga': harga,
    'tanggal_kadaluarsa': tanggalKadaluarsa,
  };
}