// ============================================================================
// FILE   : lib/models/menu_pesan.dart
// FUNGSI : MODEL DATA untuk menu yang bisa dipesan. Berisi:
//          1) kelas MenuPesan (cetakan data satu menu),
//          2) daftarMenuPesan (data semua menu),
//          3) formatRupiah (fungsi pengubah angka menjadi format "Rp 18.000").
// ============================================================================

// Kelas = "cetakan" untuk satu menu. Setiap menu punya 4 data (properti).
class MenuPesan {
  final String nama; // Nama menu, mis. 'Americano'
  final String emoji; // Gambar kecil berupa emoji
  final String kategori; // 'Kopi', 'Non-Kopi', atau 'Camilan'
  final int harga; // Harga dalam rupiah (angka bulat)

  // Konstruktor dengan parameter berurutan (posisi): nama, emoji, kategori, harga.
  // 'const' = objek dibuat sekali saat kompilasi sehingga lebih hemat memori.
  const MenuPesan(this.nama, this.emoji, this.kategori, this.harga);
}

// Daftar seluruh menu kedai. Dipakai oleh halaman Menu dan halaman Pesan,
// jadi data cukup ditulis di satu tempat (mudah diubah/ditambah).
const List<MenuPesan> daftarMenuPesan = [
  // ----- Kategori Kopi -----
  MenuPesan('Es Kopi Susu Kita', '🧋', 'Kopi', 18000),
  MenuPesan('Cappuccino Hangat', '☕', 'Kopi', 22000),
  MenuPesan('Latte Creamy', '🥛', 'Kopi', 24000),
  MenuPesan('Americano', '☕', 'Kopi', 17000),
  MenuPesan('Kopi Gula Aren', '🤎', 'Kopi', 20000),
  // ----- Kategori Non-Kopi -----
  MenuPesan('Matcha Latte', '🍵', 'Non-Kopi', 23000),
  MenuPesan('Cokelat Klasik', '🍫', 'Non-Kopi', 21000),
  MenuPesan('Lemon Tea', '🍋', 'Non-Kopi', 15000),
  // ----- Kategori Camilan -----
  MenuPesan('Croissant Butter', '🥐', 'Camilan', 19000),
  MenuPesan('Donat Gula', '🍩', 'Camilan', 10000),
  MenuPesan('Kentang Goreng', '🍟', 'Camilan', 16000),
];

// Mengubah angka menjadi format rupiah.
// Contoh: 18000 -> "Rp 18.000"
String formatRupiah(int angka) {
  final teks = angka.toString(); // Ubah angka menjadi teks: "18000"
  var hasil = ''; // Tempat menyusun hasil

  // Telusuri setiap digit dari kiri ke kanan
  for (var i = 0; i < teks.length; i++) {
    // Sisipkan titik setiap 3 digit dari belakang.
    // (teks.length - i) % 3 == 0 -> posisi tepat sebelum kelompok 3 digit.
    // 'i > 0' agar tidak ada titik di paling depan.
    if (i > 0 && (teks.length - i) % 3 == 0) hasil += '.';
    hasil += teks[i]; // Tambahkan digit ke hasil
  }
  return 'Rp $hasil';
}