import 'package:flutter/material.dart';
// Menggunakan file list_page.dart sesuai instruksi Anda
import 'list_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background utama gelap premium sesuai gambar konsep awal
      backgroundColor: const Color(0xFF0F0A07),
      appBar: AppBar(
        // PERBAIKAN: leading (ikon kiri) dan actions (ikon kanan) telah dihapus
        // Menambahkan centerTitle agar nama caffe berada tepat di tengah dengan rapi
        centerTitle: true,
        title: const Text(
          "Minimalist Caffe",
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.5),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        // Diubah menjadi putih agar terlihat jelas di atas background gelap
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Container dengan Gambar Aset (Dipertajam dengan shadow lembut)
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1E140F),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Image.asset(
                  'assets/images/kopi.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Text(
                        'Gambar tidak ditemukan',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 36),

            // Text Section (Tipografi dibuat lebih bold dan proposional)
            const Text(
              "Selamat Datang di\nMinimalist Caffe",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: Colors.white, // Diubah menjadi putih agar kontras
                height: 1.2,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              "Kami menyajikan kopi terbaik dengan biji pilihan lokal. Tempat yang tepat untuk bersantai dan menikmati momen.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.white.withOpacity(
                  0.7,
                ), // Diubah menjadi putih transparan lembut
                height: 1.6,
              ),
            ),

            const SizedBox(height: 36),

            // Tombol CTA (Dibuat lebih modern dengan shadow dan ukuran presisi)
            ElevatedButton(
              onPressed: () {
                // NAVIGASI AKTIF: Berpindah ke ListPage saat tombol diklik
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ListPage(), // Mengarah ke kelas ListPage dari list_page.dart
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(
                  0xFF8C6246,
                ), // Menggunakan cokelat bronze premium
                foregroundColor: Colors.white,
                minimumSize: const Size(
                  200,
                  56,
                ), // Menjaga ukuran tombol tetap ideal
                padding: const EdgeInsets.symmetric(horizontal: 32),
                elevation: 4,
                shadowColor: const Color(0xFF8C6246).withOpacity(0.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Lihat Menu",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Tambahan Ornamen/Informasi Kecil di bagian bawah (Ciri khas App Pro)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.brightness_1,
                  size: 8,
                  color: Colors.greenAccent,
                ),
                const SizedBox(width: 6),
                Text(
                  "Buka • 08:00 - 22:00",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withOpacity(
                      0.6,
                    ), // Menyesuaikan tema gelap
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
