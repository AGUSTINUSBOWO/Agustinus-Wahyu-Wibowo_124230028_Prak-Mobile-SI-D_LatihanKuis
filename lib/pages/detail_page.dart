// Import package yang diperlukan
import 'package:flutter/material.dart';
import 'package:pengolahan_data_d/models/game_store.dart';
import 'package:url_launcher/url_launcher.dart'; // Import package url_launcher

// DetailPage adalah StatelessWidget karena hanya menampilkan data yang diterima
class DetailPage extends StatelessWidget {
  // Variabel untuk menampung data game yang dikirim dari HomePage
  final GameStore game;

  // Constructor untuk menerima data game pas halaman ini dibuat
  const DetailPage({super.key, required this.game});

  // Fungsi untuk membuka URL
  // Menggunakan async-await karena proses membuka URL bisa memakan waktu
  Future<void> _launchURL(String url) async {
    // Mengubah String URL menjadi object Uri
    final Uri uri = Uri.parse(url);
    // Mengecek apakah perangkat bisa membuka URL tersebut
    if (!await launchUrl(uri)) {
      // Jika tidak bisa, tampilkan pesan error
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar dengan judul nama game
      appBar: AppBar(
        title: Text(game.name),
        // Tombol back akan otomatis muncul karena kita menggunakan Navigator.push
      ),
      // Body utama menggunakan SingleChildScrollView agar konten bisa di-scroll jika tidak muat di layar
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // Beri padding di sekeliling konten
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Ratakan konten ke kiri
            children: [
              // Gambar utama game
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  game.imageUrls[0], // Ambil gambar pertama dari list
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16), // Spasi vertikal

              // Nama game dengan style yang lebih besar dan tebal
              Text(
                game.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Harga dan tanggal rilis dalam satu baris
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    game.price,
                    style: TextStyle(fontSize: 20, color: Colors.green[700], fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Release: ${game.releaseDate}",
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Judul "About this game"
              const Text(
                "About this game",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Deskripsi game (About)
              Text(
                game.about,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),

              // Judul "Tags"
              const Text(
                "Tags",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Menampilkan list tags menggunakan widget Wrap agar rapi
              Wrap(
                spacing: 8.0, // Jarak horizontal antar tag
                runSpacing: 4.0, // Jarak vertikal antar baris tag
                children: game.tags.map((tag) {
                  // Chip adalah widget yang cocok untuk menampilkan tag
                  return Chip(
                    label: Text(tag),
                    backgroundColor: Colors.blueGrey[100],
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Button untuk membuka link toko game
              SizedBox(
                width: double.infinity, // Lebar button penuh
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Warna background button
                    padding: const EdgeInsets.symmetric(vertical: 16), // Padding vertikal
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12) // Sudut button lebih tumpul
                    )
                  ),
                  // Saat ditekan, panggil fungsi _launchURL dengan link toko game
                  onPressed: () {
                    _launchURL(game.linkStore);
                  },
                  child: const Text(
                    "Go to Store",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}