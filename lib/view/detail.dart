// view/detail.dart
import 'package:flutter/material.dart';

class Detail extends StatelessWidget {
  final int gameTerpilih;
  const Detail({super.key, required this.gameTerpilih});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Game')),
      body: Center(child: Text('Halaman Detail (sementara) - ID: $gameTerpilih')),
    );
  }
}