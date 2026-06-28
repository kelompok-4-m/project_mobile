import 'package:flutter/material.dart';
import 'cart_data.dart'; // Import data keranjang global
import 'cart_page.dart';

class DetailPage extends StatefulWidget {
  final String nama;
  final String harga;
  final String gambar;

  const DetailPage({
    super.key,
    required this.nama,
    required this.harga,
    required this.gambar,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // Ukuran cup yang dipilih oleh pengguna
  String _ukuranCup = "Regular";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nama),
        backgroundColor: Colors.brown[400],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menampilkan Gambar Menu
            Image.asset(
              widget.gambar,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.nama,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.harga,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.brown[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Divider(height: 40),

                  // Elemen RadioButtons untuk Pilihan Ukuran Cup
                  const Text(
                    "Pilih Ukuran Cup",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  RadioListTile<String>(
                    title: const Text("Regular (12oz)"),
                    value: "Regular",
                    groupValue: _ukuranCup,
                    activeColor: Colors.brown,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setState(() {
                        _ukuranCup = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text("Large (16oz) (+Rp 5.000)"),
                    value: "Large",
                    groupValue: _ukuranCup,
                    activeColor: Colors.brown,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setState(() {
                        _ukuranCup = value!;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.black12)),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.brown[400],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            // 1. Simpan ke Global List
            tambahKeKeranjang(
              widget.nama,
              widget.harga,
              _ukuranCup,
              widget.gambar,
            );

            // 2. Bersihkan snackbar yang sedang tampil sebelumnya (jika ada)
            ScaffoldMessenger.of(context).hideCurrentSnackBar();

            // 3. Tampilkan SnackBar dengan durasi singkat (1,5 detik)
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "${widget.nama} ($_ukuranCup) ditambahkan ke keranjang!",
                ),
                backgroundColor: Colors.green,
                duration: const Duration(
                  milliseconds: 1500,
                ), // Menghilang otomatis setelah 1,5 detik
                action: SnackBarAction(
                  label: "Lihat Cart",
                  textColor: Colors.white,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartPage()),
                    );
                  },
                ),
              ),
            );
          },
          child: const Text(
            "Tambah ke Keranjang",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
