// ============================================================================
// FILE   : lib/models/info_kopi.dart
// FUNGSI : MODEL DATA untuk informasi Menu Favorit dan Promo/Pengumuman.
//          Berisi kelas InfoKopi (cetakan data) dan dua daftar data contoh:
//          dummyMenuFavorit dan dummyPromo. "Dummy" = data contoh yang
//          ditulis langsung di kode (belum memakai database/internet).
// ============================================================================

import 'package:flutter/material.dart'; // Dibutuhkan untuk IconData & Color

// Model data untuk halaman Menu Favorit dan Promo
class InfoKopi {
  final String judul; // Judul (untuk favorit = sama dengan nama menu)
  final String tanggal; // Tanggal/periode berlaku atau jam buka
  final String kategori; // Label, mis. 'Terlaris', 'Diskon', 'Pengumuman'
  final String ringkasan; // Deskripsi singkat (tampil di kartu)
  final String isiLengkap; // Deskripsi lengkap (tampil di halaman detail)
  final IconData ikon; // Ikon bawaan Flutter untuk hiasan
  final Color warnaKartu; // Warna kartu

  // Parameter bernama ({...}) dengan 'required': semua data wajib diisi,
  // dan penulisannya jelas karena memakai nama (judul: ..., tanggal: ...).
  const InfoKopi({
    required this.judul,
    required this.tanggal,
    required this.kategori,
    required this.ringkasan,
    required this.isiLengkap,
    required this.ikon,
    required this.warnaKartu,
  });
}

// ---------------------------------------------------------------------------
// DATA MENU FAVORIT (dipakai di halaman Menu).
// Catatan: judul harus SAMA PERSIS dengan nama menu di menu_pesan.dart,
// karena halaman Menu mencocokkan keduanya berdasarkan nama.
// ---------------------------------------------------------------------------
const List<InfoKopi> dummyMenuFavorit = [
  InfoKopi(
    judul: 'Es Kopi Susu Kita',
    tanggal: 'Setiap hari, 08.00 - 22.00',
    kategori: 'Terlaris',
    ringkasan: 'Perpaduan espresso, susu segar, dan gula aren yang segar.',
    isiLengkap:
        'Es Kopi Susu Kita adalah menu paling banyak dipesan pelanggan. Dibuat dari espresso pilihan, susu segar, dan gula aren asli, disajikan dingin dengan es batu. Harga Rp 18.000 untuk ukuran kecil.',
    ikon: Icons.icecream,
    warnaKartu: Color(0xFFEFEBE9),
  ),
  InfoKopi(
    judul: 'Cappuccino Hangat',
    tanggal: 'Setiap hari, 08.00 - 22.00',
    kategori: 'Favorit',
    ringkasan: 'Espresso dengan busa susu yang lembut di setiap tegukan.',
    isiLengkap:
        'Cappuccino Kita memakai satu shot espresso, susu hangat, dan lapisan busa tebal. Cocok dinikmati pagi hari sambil bersantai. Harga Rp 22.000 untuk ukuran kecil.',
    ikon: Icons.local_cafe,
    warnaKartu: Color(0xFFFFF3E0),
  ),
  InfoKopi(
    judul: 'Latte Creamy',
    tanggal: 'Setiap hari, 08.00 - 22.00',
    kategori: 'Rekomendasi',
    ringkasan: 'Kopi lembut dengan rasa susu yang dominan dan manis ringan.',
    isiLengkap:
        'Latte Creamy cocok untuk Anda yang tidak suka kopi terlalu pahit. Rasa susunya lembut dan bisa ditambah extra shot sesuai selera. Harga Rp 24.000 untuk ukuran kecil.',
    ikon: Icons.coffee_maker,
    warnaKartu: Color(0xFFFBE9E7),
  ),
];

// ---------------------------------------------------------------------------
// DATA PROMO & PENGUMUMAN (dipakai di halaman Promo).
// ---------------------------------------------------------------------------
const List<InfoKopi> dummyPromo = [
  InfoKopi(
    judul: 'Beli 2 Gratis 1 Es Kopi Susu',
    tanggal: '1 - 7 Desember 2026',
    kategori: 'Promo Mingguan',
    ringkasan: 'Ajak temanmu, beli 2 gelas Es Kopi Susu dan dapat 1 gelas gratis.',
    isiLengkap:
        'Selama periode promo, setiap pembelian 2 gelas Es Kopi Susu Kita akan mendapat 1 gelas gratis dengan ukuran yang sama. Promo berlaku untuk makan di tempat maupun bawa pulang, selama persediaan masih ada.',
    ikon: Icons.local_offer,
    warnaKartu: Color(0xFF8D6E63),
  ),
  InfoKopi(
    judul: 'Diskon 20% untuk Pelajar',
    tanggal: 'Sepanjang Desember 2026',
    kategori: 'Diskon',
    ringkasan: 'Tunjukkan kartu pelajar atau mahasiswa untuk potongan harga.',
    isiLengkap:
        'Pelajar dan mahasiswa mendapat diskon 20% untuk semua menu minuman dengan menunjukkan kartu pelajar atau kartu mahasiswa yang masih berlaku. Diskon tidak dapat digabung dengan promo lain.',
    ikon: Icons.school,
    warnaKartu: Color(0xFFD84315),
  ),
  InfoKopi(
    judul: 'Jam Buka Spesial Akhir Tahun',
    tanggal: '24 - 31 Desember 2026',
    kategori: 'Pengumuman',
    ringkasan: 'Kopi Kita buka lebih lama sampai pukul 24.00 setiap malam.',
    isiLengkap:
        'Untuk menemani malam akhir tahun, Kopi Kita buka sampai pukul 24.00 pada tanggal 24 sampai 31 Desember 2026. Tersedia juga menu spesial musiman yang hanya ada pada periode ini.',
    ikon: Icons.nightlife,
    warnaKartu: Color(0xFF558B2F),
  ),
];
