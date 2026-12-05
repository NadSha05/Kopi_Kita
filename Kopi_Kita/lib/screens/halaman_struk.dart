// ============================================================================
// FILE   : lib/screens/halaman_struk.dart
// FUNGSI : Menampilkan struk pemesanan seperti kertas kasir. Semua data
//          dikirim dari halaman pesan. Tombol "Pesanan Baru" mengembalikan
//          nilai true agar form di halaman pesan dikosongkan.
// ============================================================================

import 'package:flutter/material.dart';
import '../models/menu_pesan.dart'; // MenuPesan + formatRupiah

// StatelessWidget: struk hanya menampilkan data, tidak mengubahnya.
class HalamanStruk extends StatelessWidget {
  // Semua data ini dikirim dari halaman pesan lewat konstruktor
  final String nama; // Nama pemesan
  final String jenis; // Di Tempat / Bawa Pulang
  final String bayar; // Tunai / QRIS
  final Map<MenuPesan, int> pesanan; // Menu beserta jumlahnya
  final int subtotal; // Total sebelum diskon
  final int diskon; // Potongan harga (0 jika tidak ada)
  final DateTime waktu; // Waktu pemesanan

  const HalamanStruk({
    super.key,
    required this.nama,
    required this.jenis,
    required this.bayar,
    required this.pesanan,
    required this.subtotal,
    required this.diskon,
    required this.waktu,
  });

  // Satu baris struk: tulisan di kiri, nilai di kanan.
  // Parameter {bool tebal = false} bersifat opsional; jika true, teks besar & tebal.
  Widget _baris(String kiri, String kanan, {bool tebal = false}) {
    final gaya = TextStyle(
      color: Colors.black87,
      fontSize: tebal ? 18 : 14, // Jika tebal: 18, jika tidak: 14
      fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Expanded: sisi kiri mengambil ruang tersisa, nilai kanan menempel di ujung
          Expanded(child: Text(kiri, style: gaya)),
          const SizedBox(width: 8),
          Text(kanan, style: gaya),
        ],
      ),
    );
  }

  // Mengubah 5 menjadi "05" (menambah angka 0 di depan sampai 2 digit)
  String _duaAngka(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    // Menyusun teks tanggal & jam, contoh: 05/12/2026  09:07
    final tanggal = '${_duaAngka(waktu.day)}/${_duaAngka(waktu.month)}/'
        '${waktu.year}  ${_duaAngka(waktu.hour)}:${_duaAngka(waktu.minute)}';

    // Nomor struk sederhana dari waktu (hanya untuk latihan).
    // '%' = sisa bagi, sehingga nomor selalu 5 digit terakhir.
    final nomor = 'KK-${waktu.millisecondsSinceEpoch % 100000}';

    return Scaffold(
      appBar: AppBar(title: const Text('Struk Pesanan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            // Lebar maksimal 380 px agar bentuknya seperti struk kertas
            constraints: const BoxConstraints(maxWidth: 380),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 10),
              ],
            ),
            child: Column(
              children: [
                // ----- Kepala struk -----
                const Text(
                  '☕ KEDAI KOPI KITA',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Text('Hangat • Nikmat • Kebersamaan'),
                const Divider(height: 24),

                // ----- Informasi pesanan -----
                _baris('No. Struk', nomor),
                _baris('Waktu', tanggal),
                _baris('Pemesan', nama),
                _baris('Jenis', jenis),
                const Divider(height: 24),

                // ----- Daftar menu yang dipesan -----
                // Satu baris untuk setiap menu: "2 x Americano ...... Rp 34.000"
                ...pesanan.entries.map(
                  (e) => _baris(
                    '${e.value} x ${e.key.nama}', // jumlah x nama menu
                    formatRupiah(e.key.harga * e.value), // harga x jumlah
                  ),
                ),
                const Divider(height: 24),

                // ----- Rincian pembayaran -----
                _baris('Subtotal', formatRupiah(subtotal)),
                // 'if' di dalam list: baris diskon hanya muncul jika diskon > 0
                if (diskon > 0)
                  _baris('Diskon Pelajar', '- ${formatRupiah(diskon)}'),
                _baris('TOTAL', formatRupiah(subtotal - diskon), tebal: true),
                _baris('Pembayaran', bayar),
                const Divider(height: 24),

                // ----- Penutup -----
                const Text(
                  'Terima kasih, selamat menikmati!',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  // Navigator.pop menutup halaman ini dan mengirim nilai balik.
                  // true = minta halaman pesan dikosongkan.
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Pesanan Baru'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}