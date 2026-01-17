class Transaksi {
  final int id;
  final String kategori;
  final String jenis;
  final int nominal;
  final DateTime tanggal;

  Transaksi({
    required this.id,
    required this.kategori,
    required this.jenis,
    required this.nominal,
    required this.tanggal,
  });

  factory Transaksi.fromMap(Map<String, dynamic> map) {
    return Transaksi(
      id: map['id'],
      kategori: map['kategori'],
      jenis: map['jenis'],
      nominal: map['nominal'],
      tanggal: DateTime.parse(map['tanggal']),
    );
  }
}
