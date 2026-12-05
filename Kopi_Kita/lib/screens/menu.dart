// ============================================================================
// FILE   : lib/screens/menu.dart
// FUNGSI : HALAMAN 2 - "Menu Kami". Menampilkan daftar semua menu:
//          menu favorit di bagian atas, lalu menu lain per kategori.
//          Halaman ini hanya untuk MELIHAT; memesan ada di halaman Pesan.
// ============================================================================

import 'package:flutter/material.dart';
import '../models/info_kopi.dart'; // Data menu favorit (InfoKopi)
import '../models/menu_pesan.dart'; // Data semua menu (MenuPesan) + formatRupiah
import 'detail_info.dart'; // Halaman detail saat kartu favorit ditekan

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  // Mencari data favorit yang namanya sama dengan menu.
  // Mengembalikan InfoKopi jika menu itu favorit, atau null jika bukan.
  // Tanda '?' pada InfoKopi? berarti nilainya boleh null.
  InfoKopi? _cariFavorit(MenuPesan menu) {
    for (final info in dummyMenuFavorit) {
      // Pencocokan dilakukan berdasarkan nama/judul
      if (info.judul == menu.nama) return info;
    }
    return null; // Tidak ditemukan -> bukan menu favorit
  }

  // Judul kelompok menu (mis. "⭐ Menu Favorit", "Kopi", dst.).
  // Dibuat sebagai fungsi agar tidak menulis kode yang sama berulang kali.
  Widget _judul(String teks) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Text(
        teks,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Membuat satu kartu menu.
  Widget _kartuMenu(BuildContext context, MenuPesan menu) {
    final favorit = _cariFavorit(menu); // Cek: apakah menu ini favorit?

    return Card(
      // Jika favorit, kartu memakai warnanya sendiri; jika null, warna default.
      color: favorit?.warnaKartu,
      child: ListTile(
        leading: Text(menu.emoji, style: const TextStyle(fontSize: 32)),
        title: Text(menu.nama),
        subtitle: Text(
          // Operator ternary: kondisi ? nilaiJikaBenar : nilaiJikaSalah
          favorit == null
              ? formatRupiah(menu.harga) // Bukan favorit: tampilkan harga saja
              : '${formatRupiah(menu.harga)} • ${favorit.kategori}', // Favorit: harga + label
        ),
        // Hanya menu favorit yang punya panah ">" dan halaman detail
        trailing: favorit == null ? null : const Icon(Icons.chevron_right),
        onTap: favorit == null
            ? null // null = kartu tidak bisa ditekan
            : () => Navigator.push(
                  // Navigator.push = membuka halaman baru di atas halaman ini
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailInfoPage(info: favorit),
                  ),
                ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ListView = daftar yang bisa digulir
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _judul('⭐ Menu Favorit'),

        // Tampilkan hanya menu yang termasuk favorit
        // where() = menyaring data, map() = mengubah tiap data menjadi widget
        ...daftarMenuPesan
            .where((menu) => _cariFavorit(menu) != null)
            .map((menu) => _kartuMenu(context, menu)),

        // Menu lainnya, dikelompokkan per kategori.
        // 'for' di dalam list (collection for): mengulang untuk tiap kategori.
        for (final kategori in ['Kopi', 'Non-Kopi', 'Camilan']) ...[
          _judul(kategori),
          // Ambil menu sesuai kategori yang BUKAN favorit
          // (supaya menu favorit tidak tampil dua kali)
          ...daftarMenuPesan
              .where((menu) =>
                  menu.kategori == kategori && _cariFavorit(menu) == null)
              .map((menu) => _kartuMenu(context, menu)),
        ],
      ],
    );
  }
}
