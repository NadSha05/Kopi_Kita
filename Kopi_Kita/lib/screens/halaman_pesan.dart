// ============================================================================
// FILE   : lib/screens/halaman_pesan.dart
// FUNGSI : HALAMAN 4 - "Pesan Kopi". Pelanggan mengisi nama, memilih menu
//          (dengan tombol tambah/kurang), memilih jenis pesanan & pembayaran,
//          mengaktifkan diskon pelajar, lalu menekan "Buat Struk".
//          Total harga dihitung otomatis.
// ============================================================================

import 'package:flutter/material.dart';
import '../models/menu_pesan.dart'; // Data menu + formatRupiah
import 'halaman_struk.dart'; // Halaman tujuan setelah menekan "Buat Struk"

// StatefulWidget karena halaman ini punya data yang berubah-ubah
// (isi keranjang, pilihan kategori, dll.).
class HalamanPesan extends StatefulWidget {
  const HalamanPesan({super.key});

  @override
  State<HalamanPesan> createState() => _HalamanPesanState();
}

class _HalamanPesanState extends State<HalamanPesan> {
  // Controller untuk membaca & mengatur isi kolom teks "Nama Pemesan"
  final TextEditingController _namaController = TextEditingController();

  // Keranjang: Map = pasangan "kunci -> nilai".
  // Kunci = menu apa (MenuPesan), nilai = berapa jumlahnya (int).
  final Map<MenuPesan, int> _keranjang = {};

  String _kategori = 'Kopi'; // Kategori menu yang sedang dilihat
  String _jenis = 'Di Tempat'; // Pilihan: 'Di Tempat' / 'Bawa Pulang'
  String _bayar = 'Tunai'; // Pilihan: 'Tunai' / 'QRIS'
  bool _pelajar = false; // Apakah dapat diskon pelajar?

  // dispose() dipanggil saat halaman dihapus dari memori.
  @override
  void dispose() {
    _namaController.dispose(); // Bersihkan controller agar tidak boros memori
    super.dispose();
  }

  // ===================== HITUNGAN =====================
  // "get" = nilai yang dihitung otomatis setiap kali dipakai.

  // Total jumlah item di keranjang.
  // fold(awal, fungsi) = menjumlahkan semua nilai, dimulai dari 0.
  int get _jumlahItem =>
      _keranjang.values.fold(0, (total, jumlah) => total + jumlah);

  // Subtotal = jumlah dari (harga x jumlah) setiap menu di keranjang.
  int get _subtotal => _keranjang.entries
      .fold(0, (total, e) => total + e.key.harga * e.value);

  // Diskon 20% hanya untuk minuman (bukan camilan).
  int get _diskon {
    if (!_pelajar) return 0; // Jika bukan pelajar, tidak ada diskon

    // Hitung total harga khusus menu yang kategorinya BUKAN 'Camilan'
    final minuman = _keranjang.entries
        .where((e) => e.key.kategori != 'Camilan')
        .fold(0, (total, e) => total + e.key.harga * e.value);

    // '~/' = pembagian bilangan bulat (hasil tanpa koma)
    return minuman * 20 ~/ 100;
  }

  // ===================== AKSI =====================

  // Mengubah jumlah menu di keranjang.
  // ubah bernilai +1 (tambah) atau -1 (kurang).
  void _ubahJumlah(MenuPesan menu, int ubah) {
    // setState() = beri tahu Flutter agar tampilan digambar ulang
    setState(() {
      // '?? 0' artinya: jika menu belum ada di keranjang, anggap jumlahnya 0
      final baru = (_keranjang[menu] ?? 0) + ubah;
      if (baru <= 0) {
        _keranjang.remove(menu); // Jumlah habis -> hapus dari keranjang
      } else if (baru <= 10) {
        _keranjang[menu] = baru; // Simpan jumlah baru (maksimal 10 per menu)
      }
    });
  }

  // Dipanggil saat tombol "Buat Struk" ditekan.
  // async/await: menunggu halaman struk ditutup sebelum melanjutkan.
  Future<void> _buatStruk() async {
    final nama = _namaController.text.trim(); // trim() = buang spasi di tepi

    // Validasi: cek dulu apakah data sudah lengkap
    if (nama.isEmpty || _keranjang.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi nama dan pilih menu dulu, ya!')),
      );
      return; // Berhenti, struk tidak dibuat
    }

    // Buka halaman struk, lalu TUNGGU sampai halaman itu ditutup.
    // Halaman struk mengembalikan nilai bool (true = "Pesanan Baru").
    final pesananBaru = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => HalamanStruk(
          nama: nama,
          jenis: _jenis,
          bayar: _bayar,
          pesanan: Map.of(_keranjang), // Kirim SALINAN keranjang
          subtotal: _subtotal,
          diskon: _diskon,
          waktu: DateTime.now(), // Waktu pemesanan saat ini
        ),
      ),
    );

    // Kosongkan form jika pelanggan menekan "Pesanan Baru".
    // 'mounted' memastikan halaman ini masih aktif sebelum memakai setState.
    if (pesananBaru == true && mounted) {
      setState(() {
        _namaController.clear();
        _keranjang.clear();
        _kategori = 'Kopi';
        _jenis = 'Di Tempat';
        _bayar = 'Tunai';
        _pelajar = false;
      });
    }
  }

  // ===================== WIDGET PEMBANTU =====================

  // Judul kecil, dibuat fungsi supaya tidak ditulis berulang.
  Widget _judul(String teks) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        teks,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Satu kartu menu dengan tombol kurang (-) dan tambah (+).
  Widget _kartuMenu(MenuPesan menu) {
    final jumlah = _keranjang[menu] ?? 0; // Jumlah menu ini di keranjang

    return Card(
      child: ListTile(
        leading: Text(menu.emoji, style: const TextStyle(fontSize: 32)),
        title: Text(menu.nama),
        subtitle: Text(formatRupiah(menu.harga)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min, // Lebar secukupnya
          children: [
            // Tombol kurang: nonaktif (null) jika jumlah masih 0
            IconButton(
              onPressed: jumlah > 0 ? () => _ubahJumlah(menu, -1) : null,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('$jumlah', style: const TextStyle(fontSize: 16)),
            // Tombol tambah: nonaktif jika sudah mencapai batas 10
            IconButton(
              onPressed: jumlah < 10 ? () => _ubahJumlah(menu, 1) : null,
              icon: const Icon(Icons.add_circle),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== TAMPILAN UTAMA =====================
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Bagian atas: formulir yang bisa digulir.
        // Expanded = memakai semua sisa ruang di atas ringkasan bawah.
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Kolom isian nama pemesan
                TextField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Pemesan',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                _judul('Pilih Menu'),

                // Tombol pilihan kategori (Kopi / Non-Kopi / Camilan)
                Wrap(
                  spacing: 8,
                  children: ['Kopi', 'Non-Kopi', 'Camilan'].map((k) {
                    return ChoiceChip(
                      label: Text(k),
                      selected: _kategori == k, // Tersorot jika sedang dipilih
                      onSelected: (_) => setState(() => _kategori = k),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 8),

                // Tampilkan menu sesuai kategori yang dipilih
                ...daftarMenuPesan
                    .where((menu) => menu.kategori == _kategori)
                    .map(_kartuMenu),

                // Pilihan jenis pesanan (pilih salah satu)
                _judul('Jenis Pesanan'),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'Di Tempat', label: Text('Di Tempat')),
                    ButtonSegment(
                        value: 'Bawa Pulang', label: Text('Bawa Pulang')),
                  ],
                  selected: {_jenis},
                  onSelectionChanged: (pilih) =>
                      setState(() => _jenis = pilih.first),
                ),

                // Pilihan metode pembayaran
                _judul('Pembayaran'),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'Tunai', label: Text('Tunai')),
                    ButtonSegment(value: 'QRIS', label: Text('QRIS')),
                  ],
                  selected: {_bayar},
                  onSelectionChanged: (pilih) =>
                      setState(() => _bayar = pilih.first),
                ),
                const SizedBox(height: 8),

                // Saklar diskon pelajar
                SwitchListTile(
                  title: const Text('Diskon Pelajar 20%'),
                  subtitle: const Text('Khusus minuman, tunjukkan kartu pelajar'),
                  value: _pelajar,
                  onChanged: (nilai) => setState(() => _pelajar = nilai),
                ),
              ],
            ),
          ),
        ),

        // Bagian bawah: ringkasan yang selalu terlihat (tidak ikut tergulir)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$_jumlahItem item'),
                    // Total bayar = subtotal dikurangi diskon
                    Text(
                      formatRupiah(_subtotal - _diskon),
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              // Tombol untuk membuat struk
              FilledButton.icon(
                onPressed: _buatStruk,
                icon: const Icon(Icons.receipt_long),
                label: const Text('Buat Struk'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}