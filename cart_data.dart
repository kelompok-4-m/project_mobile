// lib/cart_data.dart

// List global untuk menyimpan item yang ditambahkan ke keranjang
List<Map<String, dynamic>> keranjangBelanja = [];

// Fungsi untuk menambahkan item ke keranjang
void tambahKeKeranjang(
  String nama,
  String harga,
  String ukuran,
  String gambar,
) {
  keranjangBelanja.add({
    "nama": nama,
    "harga": harga,
    "ukuran": ukuran,
    "gambar": gambar,
    "tercentang": true, // Otomatis tercentang saat masuk keranjang
  });
}
