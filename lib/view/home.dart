// view/home.dart
import 'package:flutter/material.dart';
import 'package:game_app/model/game.dart';
import 'package:game_app/viewmodel/fetchgame.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Variabel untuk menyimpan data game dari Future
  late Future<List<Game>> gameList;

  @override
  void initState() {
    super.initState();
    // Memuat data saat halaman pertama kali dibuka
    gameList = fetchGames();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent.shade400,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Column(
            children: [
              // Memanggil fungsi Search Bar
              _searchBar(),
              const SizedBox(height: 10),
              // FutureBuilder untuk menampilkan data dari API
              Expanded( // Expanded dibutuhkan agar ListView bisa scroll
                child: FutureBuilder<List<Game>>(
                  future: gameList,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      // Tampilkan loading indicator saat data sedang diambil
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      // Tampilkan pesan error jika gagal
                      return Text('Error: ${snapshot.error}');
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      // Tampilkan pesan jika tidak ada data
                      return const Text('Tidak ada data game.');
                    } else {
                      // Tampilkan daftar game jika data berhasil didapat
                      final games = snapshot.data!;
                      return ListView.builder(
                        itemCount: games.length,
                        itemBuilder: (context, index) {
                          final game = games[index];
                          // GestureDetector untuk membuat item bisa di-klik
                          return GestureDetector(
                            onTap: () {
                              // Navigasi ke halaman detail (akan dibuat nanti)
                               Navigator.pushNamed(context, '/detail', arguments: game.id);
                            },
                            child: _listItem(
                              game.thumbnail,
                              game.title,
                              game.genre,
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Fungsi untuk membuat widget Search Bar
TextField _searchBar() {
  return TextField(
    cursorColor: Colors.blue,
    decoration: InputDecoration(
      fillColor: Colors.blue.shade50,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(width: 0, style: BorderStyle.none),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
      prefixIcon: const Icon(Icons.search_outlined, color: Colors.blue, size: 30),
      hintText: 'Cari game',
      hintStyle: TextStyle(fontSize: 14, color: Colors.grey.withOpacity(0.7)),
    ),
  );
}

// Fungsi untuk membuat setiap item di ListView
Card _listItem(String urlCover, String judul, String genre) {
  return Card(
    clipBehavior: Clip.antiAlias,
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    child: ListTile(
      tileColor: Colors.blue.shade50,
      leading: SizedBox(
        width: 75,
        height: 75,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(urlCover, fit: BoxFit.cover),
        ),
      ),
      title: Text(judul),
      subtitle: Text(genre),
      trailing: const Icon(Icons.more_vert),
    ),
  );
}