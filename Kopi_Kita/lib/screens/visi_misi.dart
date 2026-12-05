// ============================================================================
// FILE   : lib/screens/visi_misi.dart
// FUNGSI : HALAMAN 1 - "Tentang Kami". Menampilkan identitas kedai (header
//          hijau), Visi, dan daftar Misi Kopi Kita.
// ============================================================================

import 'package:flutter/material.dart';

// HALAMAN 1: Tentang Kami (Visi & Misi Kopi Kita)
// StatelessWidget karena isinya tetap, tidak ada data yang berubah.
class VisiMisiPage extends StatelessWidget {
  const VisiMisiPage({super.key});

  // Misi ditampilkan dalam bentuk list (daftar teks).
  // 'const' karena isinya tidak akan diubah selama aplikasi berjalan.
  final List<String> daftarMisi = const [
    'Menyajikan kopi berkualitas dari biji pilihan petani lokal.',
    'Memberikan pelayanan yang ramah, cepat, dan menyenangkan.',
    'Menciptakan suasana nyaman untuk belajar, bekerja, dan berkumpul.',
    'Menghadirkan menu baru yang kreatif dengan harga terjangkau.',
    'Menjaga lingkungan dengan mengurangi sampah plastik sekali pakai.',
  ];

  @override
  Widget build(BuildContext context) {
    // SingleChildScrollView = membuat isi halaman bisa digulir (scroll)
    // jika lebih panjang dari layar.
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0), // Jarak tepi 16 px
      child: Column(
        // stretch = anak-anak Column dibuat selebar layar
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ---------- BAGIAN 1: Header identitas kedai ----------
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              // Latar gradasi dari hijau tua ke hijau lebih muda
              gradient: const LinearGradient(
                colors: [Color(0xFF2F4A3C), Color(0xFF5F7F67)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20), // Sudut membulat
              // Bayangan lembut di bawah kotak
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2F4A3C).withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4), // Bayangan turun 4 px
                ),
              ],
            ),
            child: const Column(
              children: [
                // Lingkaran putih berisi ikon kopi
                CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.coffee, size: 40, color: Color(0xFF2F4A3C)),
                ),
                SizedBox(height: 12), // Spasi kosong vertikal
                Text(
                  'KEDAI KOPI KITA',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Hangat • Nikmat • Kebersamaan', // Slogan kedai
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ---------- BAGIAN 2: Kartu Visi ----------
          Card(
            elevation: 2,
            color: const Color(0xFFEDE6DA), // Latar krem
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: const Padding(
              padding: EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri
                children: [
                  // Judul kartu: ikon + tulisan "VISI KAMI"
                  Row(
                    children: [
                      Icon(Icons.visibility, color: Color(0xFF2F4A3C), size: 28),
                      SizedBox(width: 10),
                      Text(
                        'VISI KAMI',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F3328),
                        ),
                      ),
                    ],
                  ),
                  // Garis pemisah antara judul dan isi
                  Divider(color: Color(0xFFB7C4AE), thickness: 1.5, height: 20),
                  // Isi visi, dicetak miring (italic)
                  Text(
                    '"Menjadi kedai kopi pilihan masyarakat yang menghadirkan kopi nikmat, suasana hangat, dan kebersamaan di setiap cangkir."',
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5, // Jarak antar baris
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF1F3328),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ---------- BAGIAN 3: Kartu Misi ----------
          Card(
            elevation: 2,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              // Garis tepi hijau muda
              side: const BorderSide(color: Color(0xFFD9E2D0), width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul kartu: ikon roket + "MISI KAMI"
                  const Row(
                    children: [
                      Icon(Icons.rocket_launch,
                          color: Color(0xFFB5653B), size: 28),
                      SizedBox(width: 10),
                      Text(
                        'MISI KAMI',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2F4A3C),
                        ),
                      ),
                    ],
                  ),
                  const Divider(
                      color: Color(0xFFEDE6DA), thickness: 1.5, height: 20),

                  // Membuat satu baris untuk SETIAP misi di daftarMisi.
                  // asMap().entries -> mendapatkan pasangan (nomor urut, teks).
                  // '...' (spread) -> memasukkan semua hasil ke dalam children.
                  ...daftarMisi.asMap().entries.map((entry) {
                    final idx = entry.key + 1; // Nomor mulai dari 1 (bukan 0)
                    final teksMisi = entry.value; // Teks misinya
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Lingkaran kecil berisi nomor misi
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: const Color(0xFFB5653B),
                            child: Text(
                              '$idx', // $idx = menyisipkan nilai variabel ke teks
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Expanded agar teks panjang turun ke baris baru
                          // dan tidak keluar dari layar
                          Expanded(
                            child: Text(
                              teksMisi,
                              style: const TextStyle(
                                fontSize: 14.5,
                                height: 1.4,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
