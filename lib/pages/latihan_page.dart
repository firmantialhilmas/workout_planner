import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/latihan_model.dart';

class LatihanPage extends StatefulWidget {
  const LatihanPage({super.key});

  @override
  State<LatihanPage> createState() => _LatihanPageState();
}

class _LatihanPageState extends State<LatihanPage> {
  List<Latihan> listLatihan = [];
  bool isLoading = true;

  Future<void> getData() async {
    try {
      final response = await http.get(
        Uri.parse("http://10.0.2.2/workout_api/get_latihan.php"),
      );
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        setState(() {
          listLatihan = data.map((e) => Latihan.fromJson(e)).toList();
          isLoading = false;
        });
      } else {
        throw Exception("Gagal memuat data");
      }
    } catch (e) {
      print("Error: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Latihan")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: listLatihan.length,
              itemBuilder: (context, index) {
                final latihan = listLatihan[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(latihan.nama,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Text(
                        "${latihan.durasi} • ${latihan.kalori} kalori\n${latihan.deskripsi}"),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
