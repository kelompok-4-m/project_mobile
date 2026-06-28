import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Struktur data menu profil asli milik Anda, disesuaikan dengan skema warna premium
    final List<Map<String, dynamic>> profileItems = [
      {"icon": Icons.person_outline_rounded, "title": "Edit Profil"},
      {"icon": Icons.settings_outlined, "title": "Pengaturan"},
      {"icon": Icons.history_rounded, "title": "Riwayat Pesanan"},
      {"icon": Icons.logout_rounded, "title": "Keluar", "isExit": true},
    ];

    return Scaffold(
      // Menggunakan background gelap arang premium agar serasi dengan HomePage
      backgroundColor: const Color(0xFF0F0A07),
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Profil Pengguna",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            // Avatar Section dengan ring warna estetik khas aplikasi profesional
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF8C6246), width: 2.5),
              ),
              padding: const EdgeInsets.all(4),
              child: const CircleAvatar(
                radius: 55,
                backgroundColor: Color(0xFF1E140F),
                child: Icon(
                  Icons.person_rounded,
                  size: 60,
                  color: Colors.white54,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Informasi Nama & Email Pengguna
            const Text(
              "Irfan Ramadani",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "irfan.mobile.@email.com",
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.5),
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 40),

            // List Menu Opsional (Menggunakan skema perulangan .map dari struktur asli Anda)
            Column(
              children: profileItems.map((item) {
                final bool isExit = item['isExit'] ?? false;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    // Menggunakan kontras kartu semi-transparan (Glassmorphism ringan)
                    color: Colors.white.withOpacity(0.04),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.04)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 4,
                    ),
                    leading: Icon(
                      item['icon'],
                      // Memberikan warna merah khusus untuk tombol Keluar/Exit
                      color: isExit
                          ? Colors.redAccent
                          : const Color(0xFFC6A994),
                    ),
                    title: Text(
                      item['title'],
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isExit ? Colors.redAccent : Colors.white,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: isExit
                          ? Colors.redAccent.withOpacity(0.4)
                          : Colors.white30,
                    ),
                    onTap: () {
                      // Tempat menaruh fungsi aksi ketika tombol di klik
                      if (isExit) {
                        // Logika untuk logout aksi di sini
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
