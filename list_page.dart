import 'package:flutter/material.dart';
import 'detail_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  // Status filter kategori yang sedang aktif
  String _selectedCategory = "Semua";

  // Daftar kategori untuk elemen Chips
  final List<String> _categories = [
    "Semua",
    "Best Seller",
    "Coffee",
    "Non-Coffee",
  ];

  // Daftar data menu lengkap dengan kategori dan path gambar masing-masing
  final List<Map<String, String>> _allMenuKopi = const [
    {
      "nama": "Kopi Senja Signature",
      "harga": "Rp 25.000",
      "kategori": "Best Seller",
      "gambar": "assets/images/kopi1.jpg",
    },
    {
      "nama": "Latte Art",
      "harga": "Rp 22.000",
      "kategori": "Coffee",
      "gambar": "assets/images/latte.jpg",
    },
    {
      "nama": "Americano",
      "harga": "Rp 18.000",
      "kategori": "Coffee",
      "gambar": "assets/images/americano.jpg",
    },
    {
      "nama": "Cappuccino",
      "harga": "Rp 23.000",
      "kategori": "Best Seller",
      "gambar": "assets/images/cappucino.jpg",
    },
    {
      "nama": "Matcha Latte",
      "harga": "Rp 24.000",
      "kategori": "Non-Coffee",
      "gambar": "assets/images/matcha.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Memfilter menu berdasarkan kategori yang sedang dipilih
    final List<Map<String, String>> filteredMenu = _selectedCategory == "Semua"
        ? _allMenuKopi
        : _allMenuKopi
              .where((item) => item['kategori'] == _selectedCategory)
              .toList();

    return Scaffold(
      // PERBAIKAN: Background diubah menjadi hitam arang premium sesuai HomePage
      backgroundColor: const Color(0xFF0F0A07),
      appBar: AppBar(
        title: const Text(
          "Menu Kopi",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        // PERBAIKAN: Menyesuaikan AppBar dengan latar belakang transparan/gelap
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          // ELEMEN CHIPS: Menyaring menu kopi secara cepat
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: _categories.map((category) {
                final isSelected = _selectedCategory == category;
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    // PERBAIKAN: Warna chips disesuaikan ke palet Cokelat Bronze dan Espresso Gelap
                    selectedColor: const Color(0xFF8C6246),
                    backgroundColor: Colors.white.withOpacity(0.06),
                    checkmarkColor: Colors.white,
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFF8C6246)
                          : Colors.white.withOpacity(0.1),
                    ),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                    onSelected: (bool selected) {
                      setState(() {
                        if (selected) {
                          _selectedCategory = category;
                        }
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),
          // DAFTAR MENU KOPI (Tampil permanen tanpa timer)
          Expanded(
            child: filteredMenu.isEmpty
                ? const Center(
                    child: Text(
                      "Menu tidak ditemukan",
                      style: TextStyle(color: Colors.white54, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredMenu.length,
                    itemBuilder: (context, index) {
                      final kopi = filteredMenu[index];
                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 6,
                        ),
                        // PERBAIKAN: Kartu diubah menjadi semi-transparan (Glassmorphism ringan)
                        color: Colors.white.withOpacity(0.05),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              kopi['gambar'] ?? 'asset/kopi.jpg',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            kopi['nama']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color:
                                  Colors.white, // Teks menu diubah jadi putih
                            ),
                          ),
                          subtitle: Text(
                            kopi['harga']!,
                            style: const TextStyle(
                              color: Color(
                                0xFFC6A994,
                              ), // Warna bronze muda agar harga terlihat kontras
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors
                                .white54, // Mengubah ikon panah menjadi putih transparan
                          ),
                          onTap: () {
                            // Mengirimkan data menu yang diklik ke DetailPage
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(
                                  nama: kopi['nama']!,
                                  harga: kopi['harga']!,
                                  gambar: kopi['gambar'] ?? 'asset/kopi.jpg',
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
