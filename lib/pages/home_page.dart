import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Planner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/profil');
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/tambah'),
              child: const Text('Tambah Rencana Latihan'),
            ),
            const SizedBox(height: 16), // jarak antar tombol biar lebih rapi
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/daftar'),
              child: const Text('Daftar Rencana Latihan'),
            ),
          ],
        ),
      ),
    );
  }
}
