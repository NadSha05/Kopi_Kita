// ============================================================================
// FILE   : lib/screens/promo.dart
// FUNGSI : HALAMAN 3 - "Promo & Pengumuman". Menampilkan daftar kartu promo.
//          Jika kartu ditekan, pengguna diarahkan ke halaman detail.
// ============================================================================

import 'package:flutter/material.dart';
import '../models/info_kopi.dart'; // Sumber data promo (dummyPromo)
import 'detail_info.dart'; // Halaman detail promo

// HALAMAN 3: Promo & Pengumuman
class PromoPage extends StatelessWidget {
  const PromoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ListView.builder = daftar yang kartunya dibuat satu per satu sesuai
    // kebutuhan (efisien untuk data banyak).
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: dummyPromo.length, // Jumlah kartu = jumlah data promo
      // itemBuilder dipanggil untuk setiap item; index = urutan item (0,1,2..)
      itemBuilder: (context, index) {
        final promo = dummyPromo[index]; // Ambil data promo ke-index
        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 16), // Jarak antar kartu
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          // antiAlias: isi kartu dipotong mengikuti sudut yang membulat
          clipBehavior: Clip.antiAlias,
          // InkWell = membuat kartu bisa ditekan dengan efek riak (ripple)
          child: InkWell(
            onTap: () {
              // Pindah ke halaman detail sambil mengirim data promo yang dipilih
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailInfoPage(info: promo)),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ----- Bagian atas kartu: pita berwarna (kategori & tanggal) -----
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  color: promo.warnaKartu, // Warna berbeda tiap promo
                  child: Row(
                    children: [
                      Icon(promo.ikon, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        promo.kategori.toUpperCase(), // Ubah jadi HURUF BESAR
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          letterSpacing: 1,
                        ),
                      ),
                      // Spacer mendorong tanggal ke ujung kanan
                      const Spacer(),
                      Text(
                        promo.tanggal,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                // ----- Bagian bawah kartu: judul, ringkasan, ajakan baca -----
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        promo.judul,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        promo.ringkasan,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Tulisan "Baca Selengkapnya" + panah, rata kanan
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Baca Selengkapnya',
                            style: TextStyle(
                              color: promo.warnaKartu, // Senada dengan pita atas
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.arrow_forward,
                              size: 16, color: promo.warnaKartu),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}