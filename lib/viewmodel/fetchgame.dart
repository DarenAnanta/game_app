import 'dart:convert'; // <-- INI YANG DIPERBAIKI
import 'package:game_app/model/game.dart';
import 'package:game_app/model/detailgame.dart';
import 'package:http/http.dart' as http;

// Fungsi dari Tahap 1 untuk mengambil daftar semua game
Future<List<Game>> fetchGames() async {
  final response =
  await http.get(Uri.parse('https://www.freetogame.com/api/games'));

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    return jsonData.map((item) => Game.fromJson(item)).toList();
  } else {
    throw Exception('Gagal mengambil data game');
  }
}

// Fungsi baru untuk mengambil detail game berdasarkan ID
Future<DetailGame> fetchGameDetail(int idGame) async {
  final response = await http
      .get(Uri.parse('https://www.freetogame.com/api/game?id=$idGame'));

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body);
    return DetailGame.fromJson(jsonData);
  } else {
    throw Exception('Gagal mengambil data detail game');
  }
}
