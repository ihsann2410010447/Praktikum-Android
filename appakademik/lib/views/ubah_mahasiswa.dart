import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/mahasiswa_controller.dart';
import '../models/mahasiswa.dart';

class EditMahasiswaView extends StatefulWidget {
  final Mahasiswa mahasiswa;

  const EditMahasiswaView({super.key, required this.mahasiswa});

  @override
  State<EditMahasiswaView> createState() => _EditMahasiswaViewState();
}

class _EditMahasiswaViewState extends State<EditMahasiswaView> {
  final MahasiswaController controller = Get.find();
  final formKey = GlobalKey<FormState>();
  String? sex;
  final npmController = TextEditingController();
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final telpController = TextEditingController();
  final alamatController = TextEditingController();
  final tempatLahirController = TextEditingController();
  final tanggalLahirController = TextEditingController();

  @override
  void initState() {
    super.initState();
    npmController.text = widget.mahasiswa.npm;
    namaController.text = widget.mahasiswa.nama;
    emailController.text = widget.mahasiswa.email;
    telpController.text = widget.mahasiswa.telp;
    alamatController.text = widget.mahasiswa.alamat;
    tempatLahirController.text = widget.mahasiswa.tempatLahir;
    tanggalLahirController.text = widget.mahasiswa.tanggalLahir;
    final jk = widget.mahasiswa.sex;
    sex = (jk == 'L' || jk == 'P') ? jk : null;
  }

  Future<void> pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate:
          DateTime.tryParse(tanggalLahirController.text) ?? DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (tanggal != null) {
      // format YYYY-MM-DD
      tanggalLahirController.text = tanggal.toIso8601String().split('T').first;
    }
  }

  String? wajibDiisi(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Kolom ini wajib diisi';
    }
    return null;
  }

  Future<void> simpan() async {
    if (!formKey.currentState!.validate()) return;

    final mahasiswa = Mahasiswa(
      id: widget.mahasiswa.id,
      photo: widget.mahasiswa.photo,
      npm: npmController.text,
      nama: namaController.text,
      email: emailController.text,
      telp: telpController.text,
      alamat: alamatController.text,
      tempatLahir: tempatLahirController.text,
      tanggalLahir: tanggalLahirController.text,
      sex: sex!,
    );
    try {
      await controller.ubahMahasiswa(widget.mahasiswa.id!, mahasiswa);
      Get.back();
    } catch (e) {
      Get.snackbar('Gagal', '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Mahasiswa')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
            TextFormField(
              controller: npmController,
              validator: wajibDiisi,
              decoration: const InputDecoration(labelText: 'NPM'),
            ),
            TextFormField(
              controller: namaController,
              validator: wajibDiisi,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              validator: (nilai) => GetUtils.isEmail(nilai ?? '')
                  ? null
                  : 'Email tidak valid',
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextFormField(
              controller: telpController,
              keyboardType: TextInputType.phone,
              validator: wajibDiisi,
              decoration: const InputDecoration(labelText: 'Telepon'),
            ),
            TextFormField(
              controller: alamatController,
              validator: wajibDiisi,
              decoration: const InputDecoration(labelText: 'Alamat'),
            ),
            TextFormField(
              controller: tempatLahirController,
              validator: wajibDiisi,
              decoration: const InputDecoration(labelText: 'Tempat Lahir'),
            ),
            TextFormField(
              controller: tanggalLahirController,
              readOnly: true,
              onTap: pilihTanggal,
              validator: wajibDiisi,
              decoration: const InputDecoration(labelText: 'Tanggal Lahir'),
            ),
            DropdownButtonFormField<String>(
              initialValue: sex,
              decoration: const InputDecoration(labelText: 'Jenis Kelamin'),
              items: const [
                DropdownMenuItem(value: 'L', child: Text('Laki-Laki')),
                DropdownMenuItem(value: 'P', child: Text('Perempuan')),
              ],
              onChanged: (nilai) => sex = nilai,
              validator: (nilai) =>
                  nilai == null ? 'Pilih jenis kelamin' : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: simpan,
              child: const Text('Simpan Perubahan'),
            ),
          ],
          ),
        ),
      ),
    );
  }
}