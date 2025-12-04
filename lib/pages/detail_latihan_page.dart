import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DetailLatihanPage extends StatefulWidget {
  const DetailLatihanPage({super.key});

  @override
  State<DetailLatihanPage> createState() => _DetailLatihanPageState();
}

class _DetailLatihanPageState extends State<DetailLatihanPage> {
  late TextEditingController namaController;
  late TextEditingController durasiController;
  late TextEditingController catatanController;
  late String id;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final latihan = ModalRoute.of(context)!.settings.arguments as Map;
    id = latihan['id'];
    namaController = TextEditingController(text: latihan['nama']);
    durasiController = TextEditingController(text: latihan['durasi']);
    catatanController = TextEditingController(text: latihan['catatan']);
  }

  Future<void> updateLatihan() async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2/workout_api/update_latihan.php'),
      body: {
        'id': id,
        'nama': namaController.text,
        'durasi': durasiController.text,
        'catatan': catatanController.text,
      },
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Latihan berhasil diperbarui!')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal memperbarui latihan!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Latihan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama Latihan'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: durasiController,
              decoration: const InputDecoration(labelText: 'Durasi (menit)'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: catatanController,
              decoration: const InputDecoration(labelText: 'Catatan'),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: updateLatihan,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Perubahan'),
            ),
          ],
        ),
      ),
    );
  }
}
