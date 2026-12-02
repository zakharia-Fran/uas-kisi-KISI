// import 'produk.dart';
// import 'produksususteril.dart';
// import 'produksusuuht.dart';

// void main (){
//   List<Produk> katalog = [];

//   var produkbaru =  Produksususteril(
//     harga: 10000, id: 1, kemasan: "kaca", nama: 'Susu beruamg'
//   );
//   var produkbaru2 = Produksusuuht(harga: 12000, id: 2, nama: 'dencau', rasa: 'original');

//   katalog.add(produkbaru);
//   katalog.add(produkbaru2);

//   for (var elemen in katalog) {
//     if (elemen is Produksususteril){
//       print(elemen.getkemasan);
//     }
//     if ( elemen is Produksusuuht) {
//       print(elemen.getharga);
//     }
//   }

// }

import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// Struktur Data Global agar mudah diakses oleh seluruh fungsi
List<Produk> katalog = [];
int nomor = 1; // Auto-increment ID

void main() {
  while (true) {
    tampilmenu();
    stdout.write('Pilih menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Pilihan tidak valid, silakan coba lagi.');
    }
    print(''); // Baris kosong untuk kerapihan tampilan konsol
  }
}

// 1. Fungsi Menampilkan Menu Utama
void tampilmenu() {
  print('--Supermarket Apa Adanya--');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
}

// 2. Fungsi Tambah Produk (Menu 1)
void tambahproduk() {
  print('\n--- Tambah Produk ---');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilih jenis produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // Input Data Susu Steril
    stdout.write('Masukkan Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Masukkan Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;

    print('Pilih Kemasan: 1. Kaca | 2. Kaleng');
    stdout.write('Masukkan pilihan kemasan (1/2): ');
    String? pilihKemasan = stdin.readLineSync();

    // Konversi pilihan kemasan
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    }

    // Input Logika Diskon
    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String? adaDiskon = stdin.readLineSync()?.toLowerCase();

    int persenDiskon = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Masukkan persentase diskon (angka tanpa %): ');
      persenDiskon = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    }

    // Instansiasi Objek Produksususteril
    Produksususteril susuSteril = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // Hitung & Simpan Diskon jika > 0 menggunakan method dari mixin Diskon
    if (persenDiskon > 0) {
      double hasilDiskon = susuSteril.hargaDiskon(persenDiskon, harga);
      susuSteril.sethargadiskon = hasilDiskon;
    }

    katalog.add(susuSteril);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else if (jenis == '2') {
    // Input Data Susu UHT
    stdout.write('Masukkan Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Masukkan Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;

    stdout.write('Masukkan Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    // Instansiasi Objek Produksusuuht
    Produksusuuht susuUht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(susuUht);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else {
    print('Jenis produk tidak valid.');
  }
}

// 3. Fungsi Lihat Produk (Menu 2)
void lihatproduk() {
  print('\n--- Daftar Katalog Produk ---');
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  for (int i = 0; i < katalog.length; i++) {
    Produk item = katalog[i];
    int noUrut = i + 1;

    if (item is Produksususteril) {
      // Cek apakah memiliki harga diskon > 0
      String infoDiskon = item.gethargadiskon > 0
          ? '${item.gethargadiskon}'
          : 'Tidak ada Diskon';

      print(
        '$noUrut. id : ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getkemasan} | $infoDiskon',
      );
    } else if (item is Produksusuuht) {
      print(
        '$noUrut. id : ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getrasa}',
      );
    }
  }
}

// 4. Fungsi Hapus Produk (Menu 3)
void hapusproduk() {
  // Panggil lihatproduk() terlebih dahulu sesuai spesifikasi
  lihatproduk();

  // Proses hapus hanya berjalan jika katalog tidak kosong
  if (katalog.isEmpty) {
    return;
  }

  stdout.write('\nMasukkan ID produk yang ingin dihapus: ');
  int? idCari = int.tryParse(stdin.readLineSync() ?? '');

  if (idCari == null) {
    print('Produk tidak ada dalam list');
    return;
  }

  // Pencarian produk berdasarkan getid
  int indexDitemukan = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == idCari) {
      indexDitemukan = i;
      break;
    }
  }

  // Validasi hasil pencarian
  if (indexDitemukan == -1) {
    print('Produk tidak ada dalam list');
  } else {
    String namaProduk = katalog[indexDitemukan].getnama;
    stdout.write('Apakah Anda yakin hapus produk $namaProduk? (ya/tidak): ');
    String? konfirmasi = stdin.readLineSync()?.toLowerCase();

    if (konfirmasi == 'ya') {
      katalog.removeAt(indexDitemukan);
      print('Produk berhasil dihapus');
    } else {
      print('Produk tidak jadi dihapus');
    }
  }
}