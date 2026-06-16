import 'pesanan.dart';

class PesananPrioritas extends Pesanan {
  PesananPrioritas(
    String id,
    String namaPelanggan,
    String namaKue,
    int jumlah,
    String tanggalAmbil,
  ) : super(
          id,
          namaPelanggan,
          namaKue,
          jumlah,
          tanggalAmbil,
        );

  @override
  String tampilkanInfo() {
    return "[PRIORITAS]\n${super.tampilkanInfo()}";
  }
}