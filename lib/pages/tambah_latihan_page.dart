import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TambahLatihanPage extends StatefulWidget {
  const TambahLatihanPage({super.key});

  @override
  State<TambahLatihanPage> createState() => _TambahLatihanPageState();
}

class _TambahLatihanPageState extends State<TambahLatihanPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController durasiController = TextEditingController();
  final TextEditingController catatanController = TextEditingController();

  bool isLoading = false;

  Future<void> tambahLatihan() async {
    setState(() => isLoading = true);

    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2/workout_api/add_latihan.php'),
        body: {
          'nama': namaController.text,
          'durasi': durasiController.text,
          'catatan': catatanController.text,
        },
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Latihan berhasil ditambahkan!')),
        );
        Navigator.pushNamed(context, '/daftar');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal menambah latihan.')),
        );
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Terjadi kesalahan: $e')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Rencana Latihan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Latihan',
                prefixIcon: Icon(Icons.fitness_center),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: durasiController,
              decoration: const InputDecoration(
                labelText: 'Durasi (menit)',
                prefixIcon: Icon(Icons.timer),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: catatanController,
              decoration: const InputDecoration(
                labelText: 'Catatan',
                prefixIcon: Icon(Icons.note_alt),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                    onPressed: tambahLatihan,
                    icon: const Icon(Icons.add),
                    label: const Text('Simpan Latihan'),
                  ),
          ],
        ),
      ),
    );
  }
}
