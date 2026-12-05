// ============================================================================
// FILE   : lib/screens/navigasi_utama.dart
// FUNGSI : Kerangka utama aplikasi. Berisi AppBar di atas, isi halaman di
//          tengah, dan menu navigasi (NavigationBar) di bagian bawah untuk
//          berpindah antar 4 halaman: Tentang, Menu, Promo, Pesan.
// ============================================================================

import 'package:flutter/material.dart';
// Mengimpor keempat halaman yang akan ditampilkan
import 'visi_misi.dart';
import 'menu.dart';
import 'promo.dart';
import 'halaman_pesan.dart';

// Halaman utama yang memuat menu bawah (NavigationBar).
// Memakai StatefulWidget karena ada data yang BERUBAH, yaitu tab yang dipilih.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  // createState() menghubungkan widget ini dengan kelas State-nya.
  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

// Tanda '_' di depan nama = private (hanya bisa dipakai di file ini).
class _MainNavigationScreenState extends State<MainNavigationScreen> {
  // Menyimpan nomor tab yang sedang aktif (0 = Tentang, 1 = Menu, dst.)
  int _selectedIndex = 0;

  // Daftar halaman. Urutannya HARUS sama dengan urutan tombol navigasi bawah.
  final List<Widget> _pages = const [
    VisiMisiPage(), // index 0
    MenuPage(), // index 1
    PromoPage(), // index 2
    HalamanPesan(), // index 3
  ];

  // Judul AppBar untuk setiap halaman (urutan sama dengan _pages)
  final List<String> _titles = const [
    'Tentang Kopi Kita',
    'Menu Kami',
    'Promo & Pengumuman',
    'Pesan Kopi',
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold = kerangka halaman (appBar, body, bottomNavigationBar).
    return Scaffold(
      appBar: AppBar(
        // Judul berubah sesuai tab yang dipilih
        title: Text(_titles[_selectedIndex]),
        actions: [
          // Tombol ikon "info" di pojok kanan atas
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Tentang Aplikasi', // Teks bantuan saat ditekan lama
            onPressed: () {
              // Menampilkan pesan singkat (SnackBar) di bawah layar
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Aplikasi Kopi Kita v1.0'),
                  behavior: SnackBarBehavior.floating, // Melayang, tidak menempel
                ),
              );
            },
          ),
        ],
      ),

      // IndexedStack menumpuk semua halaman, tetapi hanya menampilkan satu
      // sesuai index. Keuntungannya: isi form pesanan TIDAK hilang saat
      // pengguna berpindah tab (state tiap halaman tetap terjaga).
      body: IndexedStack(index: _selectedIndex, children: _pages),

      // Menu pada bagian bawah layar
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex, // Tab yang sedang aktif
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFD9E2D0), // Warna sorotan tab aktif
        elevation: 8,
        // Dipanggil saat pengguna menekan salah satu tab
        onDestinationSelected: (int index) {
          // setState() memberi tahu Flutter bahwa data berubah,
          // sehingga tampilan digambar ulang dengan tab yang baru.
          setState(() {
            _selectedIndex = index;
          });
        },
        // Daftar tombol navigasi. icon = saat tidak dipilih,
        // selectedIcon = saat dipilih.
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront, color: Color(0xFF2F4A3C)),
            label: 'Tentang',
          ),
          NavigationDestination(
            icon: Icon(Icons.coffee_outlined),
            selectedIcon: Icon(Icons.coffee, color: Color(0xFF2F4A3C)),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_offer_outlined),
            selectedIcon: Icon(Icons.local_offer, color: Color(0xFF2F4A3C)),
            label: 'Promo',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart, color: Color(0xFF2F4A3C)),
            label: 'Pesan',
          ),
        ],
      ),
    );
  }
}