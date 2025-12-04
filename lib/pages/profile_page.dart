import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? user;
  bool loading = true;
  String? error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Ambil userId dari arguments (dikirim waktu login berhasil)
    final args = ModalRoute.of(context)?.settings.arguments;
    int? userId;
    if (args is int) userId = args;
    if (args is Map && args['user_id'] is int) userId = args['user_id'];

    if (userId == null) {
      setState(() {
        error = "User ID tidak ditemukan";
        loading = false;
      });
      return;
    }

    _loadProfile(userId);
  }

  Future<void> _loadProfile(int userId) async {
    setState(() {
      loading = true;
      error = null;
    });

    final res = await ApiService.getProfile(userId);
    if (res['success'] == true) {
      setState(() {
        user = res['user'];
        loading = false;
      });
    } else {
      setState(() {
        error = res['message'] ?? 'Gagal memuat profil';
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
          ? Center(child: Text(error!))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/profile.png'),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    user?['nama'] ?? 'Firmanti Alhilma',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    user?['email'] ?? 'firmanti@example.com',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.email),
                    title: Text(user?['email'] ?? '-'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: const Text('Logout'),
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/');
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
