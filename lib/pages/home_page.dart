import 'package:flutter/material.dart';
import 'package:pengolahan_data_d/data/game_store_data.dart';
import 'package:pengolahan_data_d/pages/login_page.dart';
import 'package:pengolahan_data_d/pages/profile_page.dart';
import 'package:pengolahan_data_d/pages/detail_page.dart'; 

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'), // Judul di AppBar
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const ProfilePage();
                  },
                ),
              );
            },
            icon: const Icon(Icons.person),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout_outlined, color: Colors.red),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16), // Sedikit penyesuaian padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Ratakan teks Halo ke kiri kalo.start, kalau tengah.center
          children: [
            // Tampilan Halo, username
            Text(
              "HALO, $username",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16), // Beri jarak
            // Gridview
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.6, // Atur rasio agar container tidak terlalu tinggi
                ),
                itemBuilder: (context, index) {
                  // Panggil widget _gameStore untuk setiap item
                  return _gameStore(context, index);
                },
                itemCount: gameList.length,
              ),
            )
          ],
        ),
      ),
    );
  }

  // Widget untuk menampilkan satu item game di GridView
  Widget _gameStore(BuildContext context, int index) {
    // Ambil data game berdasarkan index
    final game = gameList[index];

    // InkWell agar item bisa diklik
    return InkWell(
      // nambah aksi onTap
      onTap: () {
        // Navigator.push digunakan untuk pindah ke halaman baru (one push)
        // Halaman sebelumnya (HomePage) masih ada di tumpukan (stack)
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(game: game), // Pindah ke DetailPage dan kirim data 'game'
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12), // Buat sudutnya tumpul
        ),
        child: ClipRRect( // Pakek ClipRRect biar gambarnya mengikuti border radius container
          borderRadius: BorderRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar game
              Image.network(
                game.imageUrls[0], // Ambil gambar pertama
                height: 180, // Beri tinggi tetap pada gambar
                width: double.infinity,
                fit: BoxFit.cover, // Agar gambar memenuhi container
              ),
              // Padding untuk teks di bawah gambar
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nama game
                    Text(
                      game.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Review rata-rata
                    Text("Review: ${game.reviewAverage}"),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}