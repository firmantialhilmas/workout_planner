class Latihan {
  final int id;
  final String nama;
  final String durasi;
  final int kalori;
  final String deskripsi;

  Latihan({
    required this.id,
    required this.nama,
    required this.durasi,
    required this.kalori,
    required this.deskripsi,
  });

  factory Latihan.fromJson(Map<String, dynamic> json) {
    return Latihan(
      id: int.parse(json['id'].toString()),
      nama: json['nama'],
      durasi: json['durasi'],
      kalori: int.parse(json['kalori'].toString()),
      deskripsi: json['deskripsi'],
    );
  }
}
