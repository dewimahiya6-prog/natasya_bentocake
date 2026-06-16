import 'dart:collection';

import '../class/pesanan.dart';

class ManajemenAntrean {
  int nomorPesanan = 1;

  Queue<Pesanan> antrean = Queue<Pesanan>();

  List<Pesanan> daftarPesanan = [];

  List<Pesanan> riwayat = [];

  Map<String, int> statistik = {};

  void tambahPesanan(Pesanan p) {
    antrean.addLast(p);

    daftarPesanan.add(p);

    statistik[p.namaKue] =
        (statistik[p.namaKue] ?? 0) + 1;
  }

  void lihatAntrean() {
    if (antrean.isEmpty) {
      print("Antrean kosong");
      return;
    }

    int no = 1;

    for (var p in antrean) {
      print("\n=== Pesanan $no ===");
      print(p.tampilkanInfo());
      no++;
    }
  }

  void layaniPesanan() {
    if (antrean.isEmpty) {
      print("Tidak ada antrean");
      return;
    }

    var pesanan = antrean.removeFirst();

    riwayat.add(pesanan);

    print(
        "Pesanan ${pesanan.namaPelanggan} berhasil dilayani");
  }

  void cariPesanan(String nama) {
    bool ditemukan = false;

    for (var p in daftarPesanan) {
      if (p.namaPelanggan
          .toLowerCase()
          .contains(nama.toLowerCase())) {
        print(p.tampilkanInfo());
        ditemukan = true;
      }
    }

    if (!ditemukan) {
      print("Pesanan tidak ditemukan");
    }
  }

  void urutkanPesanan() {
    if (daftarPesanan.isEmpty) {
      print("Belum ada data pesanan.");
      return;
    }

    daftarPesanan.sort(
      (a, b) =>
          a.tanggalAmbil.compareTo(b.tanggalAmbil),
    );

    print("\n=== DATA PESANAN TERURUT ===");

    int no = 1;

    for (var p in daftarPesanan) {
      print("\nPesanan $no");
      print(p.tampilkanInfo());
      no++;
    }
  }

  void lihatRiwayat() {
    if (riwayat.isEmpty) {
      print("Belum ada riwayat pesanan.");
      return;
    }

    int no = 1;

    print("\n=== RIWAYAT PESANAN ===");

    for (var p in riwayat.reversed) {
      print("\nRiwayat $no");
      print(p.tampilkanInfo());
      no++;
    }
  }

  void tampilkanStatistik() {
    if (statistik.isEmpty) {
      print("Belum ada data statistik.");
      return;
    }

    print("\n=== STATISTIK PESANAN ===");

    statistik.forEach((kue, jumlah) {
      print("$kue : $jumlah pesanan");
    });
  }

  String generateId() {
    String id =
        "P${nomorPesanan.toString().padLeft(3, '0')}";
    nomorPesanan++;
    return id;
  }
}