import 'dart:convert';
import 'dart:async'; // <--- untuk TimeoutException
import 'package:http/http.dart' as http;

class ApiService {
  // Ganti sesuai IP kamu (kalau pakai XAMPP di laptop & emulator Android)
  // Gunakan 10.0.2.2 untuk emulator, atau IP WiFi kamu misal "192.168.1.xxx"
  static const String baseUrl = "http://10.0.2.2/workout_api";

  // ================= REGISTER =================
  static Future<Map<String, dynamic>> registerUser(
    String nama,
    String email,
    String password,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/user/register.php"),
            body: {"nama": nama, "email": email, "password": password},
          )
          .timeout(const Duration(seconds: 10)); // batas waktu agar tidak lama

      if (response.statusCode != 200) {
        return {
          "success": false,
          "message": "Server error (${response.statusCode})",
        };
      }

      return _safeJsonDecode(response.body);
    } on TimeoutException {
      return {
        "success": false,
        "message": "Koneksi timeout. Periksa jaringan Anda.",
      };
    } catch (e) {
      return {"success": false, "message": "Terjadi kesalahan: $e"};
    }
  }

  // ================= LOGIN =================
  static Future<Map<String, dynamic>> loginUser(
    String email,
    String password,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/user/login.php"),
            body: {"email": email, "password": password},
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        return {
          "success": false,
          "message": "Server error (${response.statusCode})",
        };
      }

      return _safeJsonDecode(response.body);
    } on TimeoutException {
      return {
        "success": false,
        "message": "Koneksi timeout. Silakan coba lagi.",
      };
    } catch (e) {
      return {"success": false, "message": "Terjadi kesalahan: $e"};
    }
  }

  // ================= TAMBAH LATIHAN =================
  static Future<Map<String, dynamic>> tambahLatihan(
    String nama,
    String durasi,
    String catatan,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/add_latihan.php"),
            body: {"nama": nama, "durasi": durasi, "catatan": catatan},
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        return {
          "success": false,
          "message": "Server error (${response.statusCode})",
        };
      }

      return _safeJsonDecode(response.body);
    } on TimeoutException {
      return {"success": false, "message": "Koneksi timeout. Coba lagi nanti."};
    } catch (e) {
      return {"success": false, "message": "Terjadi kesalahan: $e"};
    }
  }

  // ================= GET LATIHAN =================
  static Future<List<dynamic>> getLatihanList() async {
    try {
      final response = await http
          .get(Uri.parse("$baseUrl/get_latihan.php"))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) return [];

      final data = _safeJsonDecode(response.body);

      // handle berbagai bentuk response JSON dari PHP
      if (data is List) return data; // langsung list latihan
      if (data is Map && data['data'] != null) return data['data']; // ada di key 'data'
      return [];
    } on TimeoutException {
      return [];
    } catch (e) {
      print("Error getLatihanList: $e");
      return [];
    }
  }

  // ================= GET PROFILE =================
  static Future<Map<String, dynamic>> getProfile(int userId) async {
    try {
      final response = await http
          .get(Uri.parse("$baseUrl/user/profile.php?id=$userId"))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        return {
          "success": false,
          "message": "Server error (${response.statusCode})",
        };
      }

      final data = _safeJsonDecode(response.body);
      if (data is Map<String, dynamic>) {
        return data;
      } else {
        return {"success": false, "message": "Respon tidak valid dari server"};
      }
    } on TimeoutException {
      return {
        "success": false,
        "message": "Koneksi timeout. Silakan coba lagi.",
      };
    } catch (e) {
      return {"success": false, "message": "Terjadi kesalahan: $e"};
    }
  }

  // ================= JSON SAFE DECODE =================
  static dynamic _safeJsonDecode(String source) {
    try {
      return json.decode(source);
    } catch (_) {
      return {"success": false, "message": "Respon tidak valid dari server"};
    }
  }
}
