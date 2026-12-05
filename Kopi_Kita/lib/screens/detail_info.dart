// ============================================================================
// FILE   : lib/screens/detail_info.dart
// FUNGSI : Halaman detail yang dipakai bersama oleh Menu Favorit dan Promo.
//          Menerima satu objek InfoKopi lalu menampilkan isi lengkapnya.
// ============================================================================

import 'package:flutter/material.dart';
import '../models/info_kopi.dart'; // Model data InfoKopi

// Halaman detail untuk Menu Favorit dan Promo
class DetailInfoPage extends StatelessWidget {
  // Data yang akan ditampilkan; dikirim dari halaman sebelumnya
  final InfoKopi info;

  // 'required' = data info WAJIB diisi saat halaman ini dibuat
  const DetailInfoPage({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Judul AppBar mengikuti kategori (mis. "Terlaris", "Promo Mingguan").
      // Tombol kembali (←) otomatis muncul karena halaman dibuka lewat push.
      appBar: AppBar(
        title: Text(info.kategori),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----- Kotak ikon besar di bagian atas -----
            Container(
              width: double.infinity, // Selebar layar
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFEDE6DA),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                info.ikon, // Ikon sesuai data
                size: 64,
                color: const Color(0xFF2F4A3C),
              ),
            ),
            const SizedBox(height: 20),

            // ----- Baris tanggal / jam berlaku -----
            Row(
              children: [
                const Icon(Icons.calendar_today,
                    size: 16, color: Color(0xFFB5653B)),
                const SizedBox(width: 6),
                Text(
                  info.tanggal,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFB5653B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ----- Judul -----
            Text(
              info.judul,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                height: 1.3,
              ),
            ),
            // Garis pemisah antara judul dan isi
            const Divider(height: 30, thickness: 1.5),

            // ----- Isi lengkap -----
            Text(
              info.isiLengkap,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}