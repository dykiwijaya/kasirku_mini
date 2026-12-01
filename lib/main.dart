// // // void main() {
// // //   String namaProduk = 'Nasi Goreng';
// // //   String kategori = 'Makanan Berat';
// // //   double harga = 15000;
// // //   int stok = 20;
// // //   bool tersedia = stok > 0;
// // //   print('Nama: $namaProduk');
// // //   print('Kategori: $kategori');
// // //   print('Harga: Rp$harga');
// // //   print('Stok: $stok');
// // //   print('Tersedia: $tersedia');
// // // }
// //
// // import 'models/produk.dart';
// //
// // void main() {
// //   final nasiGoreng = Produk.restok(
// //       'MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
// //
// //   print(nasiGoreng.tampilkanInfo('Menu: '));
// //   nasiGoreng.tambahStok(5, 'kiriman pagi');
// //   nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
// //   print(nasiGoreng.cetakStruk());
// //
// //   final kategoriUnik = <String>{};
// //   kategoriUnik.add('Makanan Berat');
// //   kategoriUnik.add('Minuman Dingin');
// //   kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
// //   print(kategoriUnik); // hanya 2 elemen
// // }
//
// import 'models/produk.dart';
//
// // Bonus Generics: class ditulis DI LUAR main()
// class Kotak<T> {
//   final T isi;
//   Kotak(this.isi);
//
//   void tampilkan() => print('Isi kotak: $isi (tipe: $T)');
// }
//
// void main() {
//   // ===== Pertemuan 2: constructor & named constructor =====
//   print('--- Pertemuan 2 ---');
//   final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
//   final esTeh = Produk.baru('MNM001', 'Es Teh Manis', 'Minuman Dingin', 5000);
//
//   print('${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia: ${nasiGoreng.tersedia}');
//   print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');
//
//   // ===== Bonus Generics =====
//   print('--- Generics ---');
//   final kotakProduk = Kotak<Produk>(Produk.baru('X', 'Contoh', 'Test', 1000));
//   final kotakAngka = Kotak<int>(42);
//   kotakProduk.tampilkan();
//   kotakAngka.tampilkan();
//
//   // ===== Pertemuan 3: parameter positional, named, optional =====
//   print('--- Pertemuan 3 ---');
//   print(nasiGoreng.tampilkanInfo('Menu: '));
//   nasiGoreng.tambahStok(5, 'kiriman pagi');
//   nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
//   print(nasiGoreng.cetakStruk());
//
//   // ===== Pertemuan 4: Set =====
//   print('--- Pertemuan 4 ---');
//   final kategoriUnik = <String>{};
//   kategoriUnik.add('Makanan Berat');
//   kategoriUnik.add('Minuman Dingin');
//   kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
//   print(kategoriUnik); // hanya 2 elemen
// }

// Pertmuan Pertama
// void main() {
//   String namaProduk = 'Nasi Goreng';
//   String kategori = 'Makanan Berat';
//   double harga = 15000;
//   int stok = 20;
//   bool tersedia = stok > 0;
//   print('Nama: $namaProduk');
//   print('Kategori: $kategori');
//   print('Harga: Rp$harga');
//   print('Stok: $stok');
//   print('Tersedia: $tersedia');
// }
//
// Pertemuan Kedua
// import 'models/produk.dart';
// void main() {
//   final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat',
//       15000, 20);
//   final esTeh = Produk.baru('MNM001', 'Es Teh Manis', 'Minuman Dingin',
//       5000);
//   print('${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia:
//       ${nasiGoreng.tersedia}');
//       print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');
// }
//
// Pertemuan Ketiga
// void main() {
//   final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat',
//       15000, 20);
//   print(nasiGoreng.tampilkanInfo('Menu: '));
//   nasiGoreng.tambahStok(5, 'kiriman pagi');
//   nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
//   print(nasiGoreng.cetakStruk());
// }
//
// Pertemuan Keempat
// final kategoriUnik = <String>{};
// kategoriUnik.add('Makanan Berat');
// kategoriUnik.add('Minuman Dingin');
// kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
// print(kategoriUnik); // hanya 2 elemen
//
// Pertemuan kelima
// final p = Produk('X', 'Test', 'Test', 1000, 1); // akan MERAH — error!
//
// print('=== UJI COBA PERTEMUAN 6: INHERITANCE & MIXIN ===');
// import 'models/produk.dart';
// class ProdukMinuman extends Produk {
// bool dingin;
// ProdukMinuman(super.kode, super.nama, super.kategori, super.harga,
// super.stok, {this.dingin = false});
// ProdukMinuman.baru(String kode, String nama, double harga, {this.dingin =
// false})
//     : super.baru(kode, nama, 'Minuman', harga, 0);
// ProdukMinuman.restok(String kode, String nama, double harga, int stokAwal,
// {this.dingin = false})
//     : super.restok(kode, nama, 'Minuman', harga, stokAwal);
// }
//
// import 'models/produk_makanan.dart';
// import 'models/produk_minuman.dart';
// import 'models/diskon_mixin.dart';
//
// void main() {
// print('=== UJI COBA PERTEMUAN 5: ENKAPSULASI & VALIDASI SETTER ===');
//
// Membuat objek ProdukMakanan menggunakan named constructor restok
// final nasiGoreng = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 20);
//
// print('Nama Produk: ${nasiGoreng.nama}');
// print('Harga Awal: Rp${nasiGoreng.harga}'); // Mengakses lewat getter
//
// Menguji validasi Setter (Enkapsulasi)
// try {
// // Mencoba memasukkan harga negatif lewat setter
// nasiGoreng.harga = -5000;
// } catch (e) {
// print('Terdeteksi Error Setter: $e');
// }
//
// // Mengubah harga dengan nilai valid lewat setter
// nasiGoreng.harga = 15000;
// print('Harga Baru setelah Setter: Rp${nasiGoreng.harga}\n');
// }
//
// import 'models/produk_minuman.dart';
// import 'models/produk_makanan.dart';
// import 'models/Transaksi.dart';
//
// void main (){
// final nasiGoreng = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 20);
// final esTeh = ProdukMinuman.restok(
// 'MNM001', 'Es Teh Manis', 5000, 0);
//
// final trx = Transaksi ('TRX001')
// ..tambahItem(nasiGoreng, 2)
// ..tambahItem(esTeh, 1);
//
// print(trx.cetakStruk());
// }
//
// Pertemuan 9
// import 'package:intl/intl.dart';
// import 'models/models.dart';
//
// void main() {
// final rupiah = NumberFormat.currency(
// locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
// final nasi =
// ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10);
// print('${nasi.nama}: ${rupiah.format(nasi.harga)}'); // ?
// print(rupiah.format(1250000));                      // ?
// }