import 'package:flutter/material.dart';
import 'cart_data.dart'; // Import data keranjang
import 'list_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  String _metodePembayaran = "E-Wallet";

  // Fungsi menghitung total belanja dari item yang dicentang
  int _hitungTotal() {
    int total = 0;
    for (var item in keranjangBelanja) {
      if (item['tercentang'] == true) {
        // Mengubah string "Rp 25.000" menjadi angka 25000
        String hargaClean = item['harga']
            .replaceAll("Rp ", "")
            .replaceAll(".", "");
        int hargaItem = int.parse(hargaClean);

        // Jika ukuran Large, tambah Rp 5.000
        if (item['ukuran'] == "Large") {
          hargaItem += 5000;
        }
        total += hargaItem;
      }
    }
    return total;
  }

  void _tampilkanRincianCheckout() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            int subtotal = _hitungTotal();
            int biayaLayanan = subtotal > 0 ? 2000 : 0;
            int totalBayar = subtotal + biayaLayanan;

            return Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Rincian Pembayaran",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(),
                  const Text(
                    "Pilih Metode Pembayaran",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  RadioListTile<String>(
                    title: const Text("E-Wallet (OVO / GoPay)"),
                    value: "E-Wallet",
                    groupValue: _metodePembayaran,
                    activeColor: Colors.brown,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setModalState(() => _metodePembayaran = value!);
                      setState(() => _metodePembayaran = value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text("Tunai di Kasir"),
                    value: "Tunai",
                    groupValue: _metodePembayaran,
                    activeColor: Colors.brown,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (value) {
                      setModalState(() => _metodePembayaran = value!);
                      setState(() => _metodePembayaran = value!);
                    },
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [const Text("Subtotal"), Text("Rp $subtotal")],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Biaya Layanan"),
                      Text("Rp $biayaLayanan"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Pembayaran",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Rp $totalBayar",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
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
                        Navigator.pop(context);

                        setState(() {
                          // Hapus item yang sudah dibayar dari keranjang
                          keranjangBelanja.removeWhere(
                            (item) => item['tercentang'] == true,
                          );
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Pembayaran Berhasil via $_metodePembayaran!",
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      child: const Text(
                        "Bayar Sekarang",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalBayar = _hitungTotal();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Keranjang",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.brown[800],
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            // Jika keranjang kosong
            if (keranjangBelanja.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40.0),
                  child: Column(
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        size: 80,
                        color: Colors.brown[200],
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Keranjang Belanja Kosong",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              // Tampilkan daftar menu yang benar-benar ditambahkan
              Expanded(
                child: ListView.builder(
                  itemCount: keranjangBelanja.length,
                  itemBuilder: (context, index) {
                    final item = keranjangBelanja[index];
                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CheckboxListTile(
                        value: item['tercentang'],
                        activeColor: Colors.brown,
                        title: Text(
                          item['nama'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text("${item['ukuran']} • ${item['harga']}"),
                        secondary: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            item['gambar'],
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        onChanged: (bool? val) {
                          setState(() {
                            item['tercentang'] = val!;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 15),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.brown[400]!),
                foregroundColor: Colors.brown[600],
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ListPage()),
                );
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text(
                "Mulai Belanja / Tambah Menu",
                style: TextStyle(fontWeight: FontWeight.bold),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Total Pembayaran",
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  "Rp $totalBayar",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown[700],
                  ),
                ),
              ],
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[400],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: totalBayar > 0 ? _tampilkanRincianCheckout : null,
              child: const Text(
                "Checkout",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
