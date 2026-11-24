import 'models/produk.dart';

// Bonus Generics: class ditulis DI LUAR main()
class Kotak<T> {
  final T isi;
  Kotak(this.isi);

  void tampilkan() => print('Isi kotak: $isi (tipe: $T)');
}

void main() {
  // ===== Pertemuan 2: constructor & named constructor =====
  print('--- Pertemuan 2 ---');
  final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
  final esTeh = Produk.baru('MNM001', 'Es Teh Manis', 'Minuman Dingin', 5000);

  print('${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia: ${nasiGoreng.tersedia}');
  print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');

  // ===== Bonus Generics =====
  print('--- Generics ---');
  final kotakProduk = Kotak<Produk>(Produk.baru('X', 'Contoh', 'Test', 1000));
  final kotakAngka = Kotak<int>(42);
  kotakProduk.tampilkan();
  kotakAngka.tampilkan();

  // ===== Pertemuan 3: parameter positional, named, optional =====
  print('--- Pertemuan 3 ---');
  print(nasiGoreng.tampilkanInfo('Menu: '));
  nasiGoreng.tambahStok(5, 'kiriman pagi');
  nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
  print(nasiGoreng.cetakStruk());

  // ===== Pertemuan 4: Set =====
  print('--- Pertemuan 4 ---');
  final kategoriUnik = <String>{};
  kategoriUnik.add('Makanan Berat');
  kategoriUnik.add('Minuman Dingin');
  kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
  print(kategoriUnik); // hanya 2 elemen
}