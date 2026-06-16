import 'data_pesanan.dart';

class Pesanan extends DataPesanan {
  String id;
  String namaPelanggan;
  String namaKue;
  int jumlah;
  String tanggalAmbil;

  Pesanan(
    this.id,
    this.namaPelanggan,
    this.namaKue,
    this.jumlah,
    this.tanggalAmbil,
  );

  @override
  String tampilkanInfo() {
    return '''
ID : $id
Pelanggan : $namaPelanggan
Kue : $namaKue
Jumlah : $jumlah
Tanggal Ambil : $tanggalAmbil
''';
  }
}