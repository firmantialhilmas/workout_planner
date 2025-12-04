import 'package:flutter/material.dart';
import '../services/api_service.dart';

class DaftarLatihanPage extends StatefulWidget {
  const DaftarLatihanPage({super.key});

  @override
  State<DaftarLatihanPage> createState() => _DaftarLatihanPageState();
}

class _DaftarLatihanPageState extends State<DaftarLatihanPage> {
  late Future<List<dynamic>> _futureLatihan;

  @override
  void initState() {
    super.initState();
    _refreshList();
  }

  void _refreshList() {
    _futureLatihan = ApiService.getLatihanList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Rencana Latihan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _futureLatihan,
        builder: (context, snapshot) {
          // 1) sedang loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2) error saat ambil data
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Gagal memuat data.'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _refreshList();
                      });
                    },
                    child: const Text('Coba lagi'),
                  ),
                ],
              ),
            );
          }

          // 3) tidak ada data / empty
          final data = snapshot.data;
          if (data == null || data.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Belum ada latihan.'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _refreshList();
                      });
                    },
                    child: const Text('Refresh'),
                  ),
                ],
              ),
            );
          }

          // 4) ada data -> tampilkan ListView
          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                _refreshList();
              });
              // tunggu hasil baru
              await _futureLatihan;
            },
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 6),
              itemBuilder: (context, index) {
                final item = data[index] as Map<String, dynamic>;
                final nama = item['nama']?.toString() ?? '-';
                final durasi = item['durasi']?.toString() ?? '-';
                final catatan = item['catatan']?.toString() ?? '';

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  child: ListTile(
                    title: Text(nama),
                    subtitle: Text(
                      'Durasi: $durasi\n${catatan.isNotEmpty ? catatan : ''}',
                    ),
                    isThreeLine: catatan.isNotEmpty,
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // navigasi ke halaman detail, kirim data latihan sebagai arguments
                      Navigator.pushNamed(
                        context,
                        '/detail',
                        arguments: item,
                      ).then((_) {
                        // saat kembali dari detail, refresh list
                        setState(() {
                          _refreshList();
                        });
                      });
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // buka halaman tambah latihan, setelah kembali refresh
          await Navigator.pushNamed(context, '/tambah');
          setState(() {
            _refreshList();
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
