import 'dart:io';

void main() {
  print("=== Sistem Pemesanan Tiket Bioskop");

  stdout.write("Mau pesan berapa tiket? ");
  int jumlahTiket = int.parse(stdin.readLineSync()!);

  int totalHarga = 0;

  for (int i = 1; i <= jumlahTiket; i++) {
    print("\nData Tiket ke-$i: ");
    stdout.write("Pilih kategori yang mana? (1. Reguler / 2. VIP): ");
    int kategori = int.parse(stdin.readLineSync()!);

    if (kategori == 1) {
      totalHarga += 30000;
      print("Tiket reguler berhasil ditambahkan");
    }
    else if (kategori == 2) {
      totalHarga += 50000;
      print("Tiket VIP berhasil ditambahkan");
    }
    else {
      print("Pilihan tidak valid, pastikan memilih 1 atau 2!");
    }
  }

  print("\n" + "=" * 30);
  print("Total yang harus dibayar: Rp $totalHarga");
  print("Terima kasih");
}