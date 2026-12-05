// ============================================================================
// FILE   : lib/main.dart
// FUNGSI : Titik awal (entry point) aplikasi Kopi Kita.
//          Di sini aplikasi dijalankan dan tema (warna & gaya) global diatur.
// ============================================================================

// Mengimpor pustaka Material Design milik Flutter (Scaffold, AppBar, dll.)
import 'package:flutter/material.dart';
// Mengimpor halaman utama yang berisi menu navigasi bawah
import 'screens/navigasi_utama.dart';

// main() adalah fungsi pertama yang dijalankan saat aplikasi dibuka.
void main() {
  // runApp() menampilkan widget KopiKitaApp sebagai akar (root) aplikasi.
  runApp(const KopiKitaApp());
}

// StatelessWidget = widget yang tampilannya tetap (tidak punya data yang berubah).
// KopiKitaApp hanya mengatur pengaturan umum aplikasi, jadi cukup Stateless.
class KopiKitaApp extends StatelessWidget {
  // 'const' + 'super.key' : konstruktor standar widget agar efisien.
  const KopiKitaApp({super.key});

  // build() dipanggil Flutter untuk menggambar tampilan widget ini.
  @override
  Widget build(BuildContext context) {
    // MaterialApp = kerangka aplikasi bergaya Material Design.
    return MaterialApp(
      title: 'Kopi Kita', // Nama aplikasi (dipakai sistem, mis. di task switcher)
      debugShowCheckedModeBanner: false, // Menghilangkan pita "DEBUG" di pojok

      // ThemeData = pengaturan tema yang berlaku untuk SELURUH halaman.
      theme: ThemeData(
        useMaterial3: true, // Memakai desain Material 3 (versi terbaru)

        // ColorScheme.fromSeed membuat palet warna otomatis dari satu warna dasar.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F4A3C), // Warna dasar: hijau tua
          primary: const Color(0xFF2F4A3C), // Warna utama (tombol, dll.)
          secondary: const Color(0xFFB5653B), // Warna pendamping: cokelat terakota
          surface: const Color(0xFFFAF6EF), // Warna latar permukaan: krem
        ),

        // Gaya AppBar (bar judul di atas) agar seragam di semua halaman.
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2F4A3C), // Latar hijau tua
          foregroundColor: Colors.white, // Ikon & teks berwarna putih
          elevation: 0, // Tanpa bayangan
          centerTitle: true, // Judul di tengah
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5, // Jarak antar huruf
          ),
        ),
      ),

      // home = halaman pertama yang tampil saat aplikasi dibuka.
      home: const MainNavigationScreen(),
    );
  }
}