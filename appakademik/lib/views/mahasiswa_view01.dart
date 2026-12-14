import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/mahasiswa_controller.dart';
import 'tambah_mahasiswa.dart';
import 'ubah_mahasiswa.dart';

class MahasiswaView extends StatelessWidget {
  MahasiswaView({super.key});

  final MahasiswaController controller = Get.put(MahasiswaController());

  void konfirmasiHapus(int id, String nama) {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus Data'),
        content: Text('Yakin ingin menghapus $nama?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          TextButton(
            onPressed: () async {
              Get.back();
              try {
                await controller.hapusMahasiswa(id);
              } catch (e) {
                Get.snackbar('Gagal', '$e');
              }
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Mahasiswa')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.mahasiswaList.isEmpty) {
                return const Center(child: Text('Tidak ada data mahasiswa'));
              }
              return ListView.builder(
                itemCount: controller.mahasiswaList.length,
                itemBuilder: (context, index) {
                  final mahasiswa = controller.mahasiswaList[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.school)),
                      title: Text(mahasiswa.nama),
                      subtitle: Text(
                        'NPM: ${mahasiswa.npm}\nEmail: ${mahasiswa.email}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              Get.to(
                                () => EditMahasiswaView(mahasiswa: mahasiswa),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              konfirmasiHapus(mahasiswa.id!, mahasiswa.nama);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: ElevatedButton(
              onPressed: () => Get.to(() => const TambahMahasiswaView()),
              child: const Text('Tambah Mahasiswa'),
            ),
          ),
        ],
      ),
    );
  }
}