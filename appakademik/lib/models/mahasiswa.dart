class Mahasiswa {
  final int? id;
  final String npm;
  final String nama;
  final String tempatLahir;
  final String tanggalLahir;
  final String sex;
  final String alamat;
  final String telp;
  final String email;
  final String? photo;

  Mahasiswa({
    this.id,
    required this.npm,
    required this.nama,
    required this.tempatLahir,
    required this.tanggalLahir,
    required this.sex,
    required this.alamat,
    required this.telp,
    required this.email,
    this.photo,
  });

    factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      id: json['id'],
      npm: json['npm'] ?? json['Npm'],
      nama: json['nama'] ?? json['Nama'],
      tempatLahir: json['tempat_lahir'],
      tanggalLahir: json['tanggal_lahir'],
      sex: json['sex'] ?? json['Sex'],
      alamat: json['alamat'],
      telp: json['telp'],
      email: json['email'],
      photo: json['photo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'npm': npm,
      'nama': nama,
      'tempat_lahir': tempatLahir,
      'tanggal_lahir': tanggalLahir,
      'sex': sex,
      'alamat': alamat,
      'telp': telp,
      'email': email,
      'photo': photo,
    };
  }
}