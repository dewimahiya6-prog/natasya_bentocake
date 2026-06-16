import 'dart:io';

import 'class/pesanan.dart';
import 'antrean/manajemen_antrean.dart';

void main() {
  var sistem = ManajemenAntrean();

  while (true) {
    print("\n=== NATASYA BENTOCAKE ===");
    print("1. Tambah Pesanan");
    print("2. Lihat Antrean");
    print("3. Cari Pesanan");
    print("4. Urutkan Pesanan");
    print("5. Layani Pesanan");
    print("6. Riwayat Pesanan");
    print("7. Statistik");
    print("8. Keluar");

    stdout.write("Pilih Menu : ");
    int pilih = int.parse(stdin.readLineSync()!);

    switch (pilih) {
      case 1:
        stdout.write("Nama Pelanggan : ");
        String nama = stdin.readLineSync()!;

        stdout.write("Nama Kue : ");
        String kue = stdin.readLineSync()!;

        stdout.write("Jumlah : ");
        int jumlah = int.parse(stdin.readLineSync()!);

        stdout.write("Tanggal Ambil : ");
        String tanggal = stdin.readLineSync()!;

        // ID otomatis
        String id = sistem.generateId();

        sistem.tambahPesanan(
          Pesanan(
            id,
            nama,
            kue,
            jumlah,
            tanggal,
          ),
        );

        print("\nPesanan berhasil ditambahkan.");
        print("ID Pesanan : $id");
        break;

      case 2:
        sistem.lihatAntrean();
        break;

      case 3:
        stdout.write("Cari Nama Pelanggan : ");
        String cari = stdin.readLineSync()!;

        sistem.cariPesanan(cari);
        break;

      case 4:
        sistem.urutkanPesanan();
        break;

      case 5:
        sistem.layaniPesanan();
        break;

      case 6:
        sistem.lihatRiwayat();
        break;

      case 7:
        sistem.tampilkanStatistik();
        break;

      case 8:
        print("Program selesai.");
        exit(0);

      default:
        print("Menu tidak tersedia.");
    }
  }
}